#!/usr/bin/osascript
-- Alternative approach using window management
tell application "League Of Legends.app"
    activate
    reopen
end tell

delay 0.5

tell application "System Events"
    tell process "League Of Legends"
        set frontmost to true
        -- Try to click on the first window to ensure it's active
        try
            click window 1
        end try
        -- Press Command+Tab to cycle and return focus
        try
            key code 48 using command down -- Tab key with Command
            delay 0.1
            key code 48 using command down -- Tab key with Command again to return
        end try
    end tell
end tell