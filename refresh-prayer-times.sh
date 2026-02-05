#!/bin/bash
# Prayer Times Refresh Script
# Fetches prayer times from API and outputs JSON

API_URL="https://api.myquran.com/v3/sholat/jadwal/fc221309746013ac554571fbd180e1c8/today"

# Fetch prayer times
RESPONSE=$(curl -s "$API_URL")

if [ $? -ne 0 ]; then
    echo "Error: Failed to fetch prayer times"
    exit 1
fi

# Output the response
echo "$RESPONSE"
