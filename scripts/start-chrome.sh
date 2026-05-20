#!/bin/bash
# Launch Chrome with remote debugging for Playwright CDP connection.
# Skips if port 9222 is already in use.

CDP_PORT=9222
PID_FILE="/tmp/tpl-chrome.pid"
USER_DATA_DIR="/tmp/tpl-chrome-profile"
CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

# Check if port is already in use
if lsof -ti tcp:$CDP_PORT > /dev/null 2>&1; then
  echo "Port $CDP_PORT already in use — skipping Chrome launch."
  exit 0
fi

# Verify Chrome exists
if [ ! -f "$CHROME_PATH" ]; then
  echo "Chrome not found at: $CHROME_PATH"
  exit 1
fi

# Launch Chrome with remote debugging
# --remote-allow-origins=* allows Playwright full CDP access (context management, downloads)
# --disable-background-networking reduces interference with CDP commands
"$CHROME_PATH" \
  --remote-debugging-port=$CDP_PORT \
  --remote-allow-origins=* \
  --user-data-dir="$USER_DATA_DIR" \
  --no-first-run \
  --no-default-browser-check \
  --disable-background-networking \
  --disable-client-side-phishing-detection \
  --disable-default-apps \
  --disable-extensions \
  --disable-hang-monitor \
  --disable-popup-blocking \
  --disable-prompt-on-repost \
  --disable-sync \
  --metrics-recording-only \
  --no-first-run \
  --safebrowsing-disable-auto-update \
  &>/dev/null &

CHROME_PID=$!
echo $CHROME_PID > "$PID_FILE"
echo "Chrome launched (PID: $CHROME_PID) with remote debugging on port $CDP_PORT"

# Wait for port to be ready (up to 10 seconds)
for i in $(seq 1 20); do
  if curl -s "http://localhost:$CDP_PORT/json/version" > /dev/null 2>&1; then
    echo "Chrome DevTools Protocol ready on port $CDP_PORT"
    exit 0
  fi
  sleep 0.5
done

echo "Warning: Chrome started but port $CDP_PORT not responding after 10s"
exit 1
