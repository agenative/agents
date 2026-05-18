.PHONY: adk

adk: check-playwright
	./run.sh

check-playwright:
	@which npx > /dev/null 2>&1 || (echo "npx not found. Install Node.js first." && exit 1)
	@npx --yes @playwright/mcp --version > /dev/null 2>&1 || npm install -g @playwright/mcp
