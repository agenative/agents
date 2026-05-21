from google.adk.agents import Agent
from google.adk.tools.mcp_tool.mcp_toolset import McpToolset
from google.adk.tools.mcp_tool.mcp_session_manager import StdioConnectionParams
from mcp import StdioServerParameters
import os



# Load instructions from prompts.md
from .utils import load_prompts, load_skills

prompts_txt = load_prompts('agents/web_automation/prompt.md')
skill_toolset = load_skills(['agents/web_automation/skills/reserve-tpl-pass'])

playwright_tools = McpToolset(
    connection_params=StdioConnectionParams(
        server_params=StdioServerParameters(
            command="npx",
            args=["@playwright/mcp@latest", "--cdp-endpoint", "http://localhost:9222"],
        ),
        timeout=300.0,
    ),
)

root_agent = Agent(
    model=f"azure/{os.environ['AZURE_DEPLOYMENT']}",
    name='WebAppTestAgent',
    description='A Web App Testing Agent that can use Playwright to interact with web pages and perform tasks based on user instructions to complete the test tasks.',
    instruction=prompts_txt,
    tools=[playwright_tools, skill_toolset],
)
