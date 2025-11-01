#!/bin/bash

# Configuration
APP_URL="http://localhost:8080"        # Change to your application's URL
LOG_FILE="/var/log/app_uptime.log"     # Log file location

# Ensure log file exists and has correct permissions
if [ ! -f "$LOG_FILE" ]; then
    sudo touch $LOG_FILE
    sudo chmod 644 $LOG_FILE
fi

# Get current timestamp
CURRENT_TIME=$(date '+%Y-%m-%d %H:%M:%S')

# Perform HTTP request and capture status code
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

# Check application health
if [ "$HTTP_STATUS" -eq 200 ]; then
    STATUS="UP"
    MESSAGE="Application is functioning correctly."
else
    STATUS="DOWN"
    MESSAGE="Application is unavailable or not responding."
fi

# Log result
echo "$CURRENT_TIME | STATUS: $STATUS | HTTP_CODE: $HTTP_STATUS | $MESSAGE" | sudo tee -a $LOG_FILE > /dev/null

# Display output for user
echo "[$CURRENT_TIME] Application is $STATUS (HTTP $HTTP_STATUS)"


