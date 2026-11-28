#!/bin/bash
php ../src/translationtool.php create-pot-files

# Remove unstable data like "POT-Creation-Date: 2024-09-10 14:25+0200\n"
cat translationfiles/templates/tests.pot | \
	# Remove meta data
	tail -n +21 | \
	# And remove the development path
	sed -e "s/${PWD//\//\\/}\\///" > expected.pot

CHANGED_LINES=$(git diff expected.pot | wc -l)

if ! [[ "$CHANGED_LINES" = "0" ]]; then
	echo 'POT file changed'
	git diff expected.pot
	exit 1
fi

# Convert a translated PO file to the l10n files of Nextcloud
rm -f l10n/de.js l10n/de.json
if ! php ../src/translationtool.php convert-po-files > /dev/null; then
	echo 'Converting the PO files failed'
	exit 1
fi

if ! git diff --quiet -- l10n/ || [ -n "$(git ls-files --others --exclude-standard -- l10n/)" ]; then
	echo 'l10n files changed'
	git status --short -- l10n/
	git diff l10n/
	exit 1
fi

# Report translation calls that xgettext cannot extract
php ../src/translationtool.php check-files | grep -E '^(\*\* Warning|> Starting|  ->)' | sed -e "s#${PWD}/##" > expected-check-files.txt

CHANGED_LINES=$(git diff expected-check-files.txt | wc -l)

if ! [[ "$CHANGED_LINES" = "0" ]]; then
	echo 'check-files output changed'
	git diff expected-check-files.txt
	exit 1
fi

# Lint the source strings missing in the base checkout, as plain text and as GitHub annotations, then all of them
lint() {
	php ../src/translationtool.php lint-source-strings "$@"
	echo "exit $?"
}
{
	lint --base=../tests-base
	lint --base=../tests-base --format=github
	lint
} | grep -E ': (error|warning): |^::|source strings$|^exit ' > expected-lint.txt

CHANGED_LINES=$(git diff expected-lint.txt | wc -l)

if ! [[ "$CHANGED_LINES" = "0" ]]; then
	echo 'Lint result changed'
	git diff expected-lint.txt
	exit 1
fi

# A Vue file that the patterns can't read stops the run instead of losing its strings, and leaves no generated files behind
if OUTPUT=$(php -d pcre.jit=0 -d pcre.backtrack_limit=1 ../src/translationtool.php create-pot-files 2>&1) \
	|| [[ "$OUTPUT" != *'Could not read the translations of'* ]] \
	|| compgen -G 'special*FakeDummyForL10nScript.*' > /dev/null; then
	echo 'A failing pattern did not stop the run or left generated files behind'
	echo "$OUTPUT" | tail -n 5
	exit 1
fi

# Batched extraction must give the pot file of one xgettext call per file
TOOL="$PWD/../src/translationtool.php"
APPS=$(mktemp -d)
trap 'chmod -R u+r "$APPS"; rm -rf "$APPS"' EXIT

# Without Vue files the first file has no strings, the pot file is still created by a single file and gets the same header
mkdir -p "$APPS/header/l10n" "$APPS/header/src"
echo "t('app', 'First string');" > "$APPS/header/src/a.js"
echo "t('app', 'Second string');" > "$APPS/header/src/b.js"
echo "t('app', 'Third string');" > "$APPS/header/src/c.js"
(cd "$APPS/header" && php "$TOOL" create-pot-files > /dev/null 2>&1)
if [ "$(grep -h '^msgid "[^"]' "$APPS"/header/translationfiles/templates/*.pot 2>/dev/null)" != $'msgid "First string"\nmsgid "Second string"\nmsgid "Third string"' ]; then
	echo 'Strings are missing in the pot file'
	exit 1
fi
if ! grep -q 'charset=UTF-8' "$APPS"/header/translationfiles/templates/*.pot; then
	echo 'The pot file header changed'
	exit 1
fi

# A file xgettext cannot read must not drop the strings of the other files
mkdir -p "$APPS/unreadable/l10n" "$APPS/unreadable/src"
echo "t('app', 'First string');" > "$APPS/unreadable/src/a.js"
echo "t('app', 'Unreadable string');" > "$APPS/unreadable/src/b.js"
echo "t('app', 'Third string');" > "$APPS/unreadable/src/c.js"
chmod 000 "$APPS/unreadable/src/b.js"
if [ -r "$APPS/unreadable/src/b.js" ]; then
	echo 'Skipping the unreadable file test, the file is still readable'
else
	(cd "$APPS/unreadable" && php "$TOOL" create-pot-files > /dev/null 2>&1)
	if [ "$(grep -h '^msgid "[^"]' "$APPS"/unreadable/translationfiles/templates/*.pot 2>/dev/null)" != $'msgid "First string"\nmsgid "Third string"' ]; then
		echo 'The strings of readable files were lost'
		exit 1
	fi
fi
