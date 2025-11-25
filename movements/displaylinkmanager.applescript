#!/usr/bin/osascript
-- Enhanced AppleScript to manage DisplayLink Manager
-- If not running: Open via Spotlight search
-- If running: Go to settings and quit

-- Check if DisplayLink Manager is running
tell application "System Events"
    set isRunning to exists (processes whose name is "DisplayLink Manager")
end tell

if not isRunning then
    -- DisplayLink Manager is not running - open it via Spotlight
    tell application "System Events"
        -- Open Spotlight search (Cmd+Space)
        keystroke " " using {command down}
        delay 1
        
        -- Type "DisplayLink Manager"
        keystroke "DisplayLink Manager"
        delay 1
        
        -- Press Return to open the app
        keystroke return
        delay 2
    end tell
    
else
    -- DisplayLink Manager is running - it's a menu bar app, click its icon and quit
    tell application "System Events"
        try
            -- Click on the DisplayLink Manager menu bar icon
            click menu bar item 1 of menu bar 1 of application process "DisplayLink Manager"
            delay 0.5
            
            -- Look for quit option in the dropdown menu
            try
                click menu item "Quit DisplayLink Manager" of menu 1 of menu bar item 1 of menu bar 1 of application process "DisplayLink Manager"
            on error
                -- Try alternative quit menu item names
                try
                    click menu item "Quit" of menu 1 of menu bar item 1 of menu bar 1 of application process "DisplayLink Manager"
                on error
                    -- Try "Exit" as another possible menu item
                    click menu item "Exit" of menu 1 of menu bar item 1 of menu bar 1 of application process "DisplayLink Manager"
                end try
            end try
            
        on error
            -- Final fallback: try to terminate the process directly
            do shell script "pkill 'DisplayLink Manager'"
        end try
    end tell
end if