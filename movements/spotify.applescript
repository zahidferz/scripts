#!/bin/sh
tell application "Arc"
  tell window (1 as number)
    tell tab (203 as number) to select
  end tell

  activate
end tell