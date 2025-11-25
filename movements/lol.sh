#!/usr/bin/osascript
-- Bring League of Legends.app to the front and hide LeagueClient
tell application "League of Legends.app" to activate

-- Bring League of Legends game window to front
tell application "System Events"
    tell process "League Of Legends"
        set frontmost to true
        try
            set visible of every window to true
            -- Try to focus on the main game window (usually the largest or first window)
            if (count of windows) > 0 then
                set mainWindow to window 1
                perform action "AXRaise" of mainWindow
            end if
        end try
    end tell
end tell

-- Keep LeagueClient hidden or in background
tell application "System Events"
    try
        tell process "LeagueClient"
            set visible of every window to false
        end tell
    end try
end tell

