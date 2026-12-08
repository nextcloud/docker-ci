#!/usr/bin/env bash
# The font cache built into the image doesn't match the font directories:
# image layers keep their modification times only to the second.
# Without a valid cache, every PHP process that renders an avatar scans all fonts again.
fc-cache
/usr/local/bin/initnc.sh
/usr/local/bin/run.sh
