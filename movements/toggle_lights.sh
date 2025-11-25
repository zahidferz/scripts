#!/bin/bash

# Light Toggle Script
# Replace these with your actual shortcut names
LIGHTS_ON_SHORTCUT="Set on Z"
LIGHTS_OFF_SHORTCUT="Set off Z"

# File to store the current state
STATE_FILE="$HOME/.lights_state"

# Check if state file exists and read current state
if [[ -f "$STATE_FILE" ]]; then
    CURRENT_STATE=$(cat "$STATE_FILE")
else
    # Default to "off" if no state file exists
    CURRENT_STATE="off"
fi

# Toggle based on current state
if [[ "$CURRENT_STATE" == "off" ]]; then
    echo "Turning lights ON..."
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_ON_SHORTCUT"
    if [[ $? -eq 0 ]]; then
        echo "on" > "$STATE_FILE"
        echo "✅ Lights turned ON"
    else
        echo "❌ Failed to turn lights ON"
    fi
else
    echo "Turning lights OFF..."
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    sleep 0.3
    shortcuts run "$LIGHTS_OFF_SHORTCUT"
    if [[ $? -eq 0 ]]; then
        echo "off" > "$STATE_FILE"
        echo "✅ Lights turned OFF"
    else
        echo "❌ Failed to turn lights OFF"
    fi
fi