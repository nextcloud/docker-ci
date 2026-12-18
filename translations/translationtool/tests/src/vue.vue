<!--
  - SPDX-FileCopyrightText: 2024 Nextcloud GmbH and Nextcloud contributors
  - SPDX-License-Identifier: AGPL-3.0-or-later
-->

<template>
	<!-- TRANSLATORS VUE string with plain text -->
	{{ t('test', 'VUE String') }}
	<!-- TRANSLATORS VUE string with parameters -->
	{{ t('test', 'VUE String with inline {parameter}', { parameter: 'Parameter' }) }}
	<!-- TRANSLATORS VUE string with wrapped parameters -->
	{{ t('test', 'VUE String with wrapped {parameter}', {
		parameter: 'Parameter',
	}) }}

	<!-- TRANSLATORS VUE plural with plain text -->
	{{ n('test', 'VUE %n Plural', 'VUE %n Plurals', 6) }}
	<!-- TRANSLATORS VUE plural with parameters -->
	{{ n('test', 'VUE %n Plural with %s', 'VUE %n Plurals with %s', 6, { parameter: 'Parameter' }) }}
	<!-- TRANSLATORS VUE plural with wrapped parameters -->
	{{ n('test', 'VUE %n Plural with wrapped %s', 'VUE %n Plurals with wrapped %s', 6,  {
		parameter: 'Parameter',
	}) }}

	<!-- TRANSLATORS VUE Fix for https://github.com/nextcloud/docker-ci/pull/663 - Part 1 -->
	{{ test ? t('test', 'VUE String testing') : t('test', 'VUE String not') }}

	<!-- TRANSLATORS VUE Fix for https://github.com/nextcloud/docker-ci/pull/663 - Part 2 -->
	{{ t("test", "VUE String with followup double quotes") }}: {{ data["random property"] }}

	<!-- TRANSLATORS VUE string in double quotes with an app ID in single quotes -->
	{{ t('test', "VUE You've got mixed quotes") }}
	{{ t('test', "VUE A \"quoted\" word") }}
	{{ n('test', "VUE %n file with mixed quotes", "VUE %n files with mixed quotes", 2) }}

	<!-- TRANSLATORS VUE first of two strings on a line -->
	<button :title="t('test', 'VUE Title on a line with two strings')">{{ t('test', 'VUE Label on a line with two strings') }}</button>

	{{ t('test', 'VUE joined ' + "parts") }}
	{{ t('test', 'VUE joined with a variable ' + name) }}
	{{ t('test', 'VUE block comment ' + /* it's a note */ 'between joined parts') }}
	<NcButton :title="t('test', 'VUE line comment ' +
		// it's a note
		'between joined parts')" />
	{{ t /* note */ (/* note */ 'test' /* note */, /* note */ 'VUE comments around the app ID') }}
	{{ n('test', 'VUE %n comment before the plural', /* note */ 'VUE %n comments before the plural', 2) }}
	{{ t('test', 'VUE text before a call',t('test','VUE call right after a comma')) }}
	{{ t('test', '') }}
	{{ n('test', '', 'VUE plural of an empty singular', 2) }} {{ t('test', 'VUE string after an empty singular') }} <!-- TRANSLATORS VUE hint after an empty singular -->

	{{ n('test', '%n VUE singular in single quotes', "%n VUE plurals in double quotes", 2) }}
	<NcButton :title="
		/* TRANSLATORS VUE hint in a script comment */
		t('test', 'VUE Attribute with a script comment')" />
	{{ t('test', 'VUE long text with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words with many words') }}
	{{ t('test', 'VUE String after a long text') }}

	<!-- TRANSLATORS VUE hint above the first of two equal calls -->
	{{ t('test', 'VUE Equal call') }}
	<!-- TRANSLATORS VUE hint above the second of two equal calls -->
	{{ t('test', 'VUE Equal call') }}

	<button :aria-label="t('test', 'test')">content</button>
	<button :aria-label="n('test', 'one test', '%n tests', 6)">content</button>
	{{ text }}
</template>

<script>
export default {
	computed: {
		text() {
			// ensure we also handle formats like this
			return n(
				'forms',
				'one string',
				'%n strings',
				6,
			)
		}
	}
}
</script>
