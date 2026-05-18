.PHONY: adkagents

adkagents: check-playwright
	uv run adk web agents

check-playwright:
	@which npx > /dev/null 2>&1 || (echo "npx not found. Install Node.js first." && exit 1)
	@npx --yes @playwright/mcp --version > /dev/null 2>&1 || npm install -g @playwright/mcp
