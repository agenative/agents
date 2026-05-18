AGENT_NAME=$1

if [ -z "$AGENT_NAME" ]; then
  echo "No agent name provided. Running all agents with adk web..."
  uv run adk web agents
  exit 0
fi

if [ ! -d "agents/$AGENT_NAME" ]; then
  echo "Agent '$AGENT_NAME' does not exist."
  exit 1
fi

# List of adk agents
ADK_AGENTS=("summerplan")

# If AGENT_NAME is in the list of adk agents, do adk web to run the agent
if [[ " ${ADK_AGENTS[@]} " =~ " ${AGENT_NAME} " ]]; then
  echo "Running $AGENT_NAME agent with adk web..."
  uv run adk web agents
else
  echo "Please add the new agent '$AGENT_NAME' to run.sh..."
  exit 1
fi