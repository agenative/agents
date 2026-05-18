from google.adk.agents import Agent
from google.adk.tools.mcp_tool.mcp_toolset import McpToolset
from mcp import StdioServerParameters
import os

# Load instructions from prompts.md
from .prompt_utils import load_prompts

prompts_txt = load_prompts('agents/summerplan/prompts.md')

playwright_tools = McpToolset(
    connection_params=StdioServerParameters(
        command="npx",
        args=["@playwright/mcp@latest"],
    ),
)

root_agent = Agent(
    model=f"azure/{os.environ['AZURE_DEPLOYMENT']}",
    name='root_agent',
    description='A helpful assistant for user questions.',
    instruction=prompts_txt,
    tools=[playwright_tools],
)
