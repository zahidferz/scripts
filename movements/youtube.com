#!/usr/bin/osascript
-- Enhanced AppleScript to open Arc, create a new tab, and go to YouTube
tell application "Arc"
    activate
end tell

delay 1

tell application "System Events"
    -- Bring Arc to the front
    tell process "Arc"
        set frontmost to true
        -- Control 1
        keystroke "1" using {control down}
        delay 0.1
        -- Open a new tab (Cmd+T)
        keystroke "t" using {command down}
        delay 0.1
        -- Type the youtube down and press Return
        keystroke "youtube"
        delay 0.1
        key code 125
        delay 0.1
        keystroke return
    end tell
end tell
