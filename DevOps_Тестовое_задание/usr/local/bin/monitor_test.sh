#!/bin/bash

LOG_FILE="/var/log/monitoring.log"
PROCESS="test"
URL="https://test.cлoи/monitoring/test/api"

# check if process is running
if pgrep -x "$PROCESS" > /dev/null
then
    echo "$(date) - $PROCESS is running" >> $LOG_FILE
else
    echo "$(date) - $PROCESS not found, restarting..." >> $LOG_FILE
    /usr/bin/$PROCESS &   # simple restart (assuming binary in /usr/bin)
fi

# ping URL
curl -s -o /dev/null $URL || echo "$(date) - cannot reach $URL" >> $LOG_FILE
