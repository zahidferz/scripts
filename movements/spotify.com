#!/bin/bash
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"
arc-cli select-tab 1 "$(arc-cli list-tabs --json  | jq '.[] | select(.title == "spotify pin")' | jq -r '.tabId')"