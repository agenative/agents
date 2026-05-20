.PHONY: adk start-chrome stop-chrome

adk: check-playwright start-chrome
	./run.sh

start-chrome:
	@chmod +x scripts/start-chrome.sh
	@scripts/start-chrome.sh

stop-chrome:
	@chmod +x scripts/stop-chrome.sh
	@scripts/stop-chrome.sh

check-playwright:
	@which npx > /dev/null 2>&1 || (echo "npx not found. Install Node.js first." && exit 1)
	@npx --yes @playwright/mcp --version > /dev/null 2>&1 || npm install -g @playwright/mcp
