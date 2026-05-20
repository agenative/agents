#!/bin/bash
# Stop the Chrome instance launched by start-chrome.sh

PID_FILE="/tmp/tpl-chrome.pid"

if [ ! -f "$PID_FILE" ]; then
  echo "No Chrome PID file found — nothing to stop."
  exit 0
fi

CHROME_PID=$(cat "$PID_FILE")

if kill -0 "$CHROME_PID" 2>/dev/null; then
  kill "$CHROME_PID" 2>/dev/null
  sleep 1
  # Force kill if still running
  if kill -0 "$CHROME_PID" 2>/dev/null; then
    kill -9 "$CHROME_PID" 2>/dev/null
  fi
  echo "Chrome (PID: $CHROME_PID) stopped."
else
  echo "Chrome (PID: $CHROME_PID) was not running."
fi

rm -f "$PID_FILE"
