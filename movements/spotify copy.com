#!/bin/sh
node me/arc-cli/dist/index.js select-tab 1 203
arc-cli select-tab 1 "$(arc-cli list-tabs --json  | jq '.[] | select(.title == "spotify pin")' | jq -r '.tabId')"