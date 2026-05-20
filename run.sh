#!/bin/bash
AGENT_NAME=$1

# Ensure Chrome is stopped when the script exits
trap 'scripts/stop-chrome.sh' EXIT

kill_port_8000() {
  local pid
  pid=$(lsof -ti tcp:8000 2>/dev/null)
  if [ -n "$pid" ]; then
    echo "Killing process(es) occupying port 8000: $pid"
    kill -9 $pid 2>/dev/null
    sleep 1
  fi
}

run_with_restart() {
  kill_port_8000
  echo "Press 'r' to restart."
  set -m  # Enable job control so background jobs get their own process group
  while true; do
    eval "$@" </dev/null &
    local PID=$!

    local should_restart=false
    while kill -0 "$PID" 2>/dev/null; do
      local key
      if IFS= read -r -s -n1 -t 1 key && [[ "$key" == "r" ]]; then
        should_restart=true
        echo -e "\nRestarting..."
        kill -- -"$PID" 2>/dev/null  # Kill the entire process group
        wait "$PID" 2>/dev/null
        sleep 1  # Wait for port to be released
        break
      fi
    done

    if $should_restart; then
      continue
    else
      wait "$PID" 2>/dev/null
      break
    fi
  done
  set +m
}

if [ -z "$AGENT_NAME" ]; then
  echo "No agent name provided. Running all agents with adk web..."
  run_with_restart uv run adk web agents
  exit 0
fi

if [ ! -d "agents/$AGENT_NAME" ]; then
  echo "Agent '$AGENT_NAME' does not exist."
  exit 1
fi

# List of adk agents
ADK_AGENTS=("web_automation")

# If AGENT_NAME is in the list of adk agents, do adk web to run the agent
if [[ " ${ADK_AGENTS[@]} " =~ " ${AGENT_NAME} " ]]; then
  echo "Running $AGENT_NAME agent with adk web..."
  run_with_restart uv run adk web agents
else
  echo "Please add the new agent '$AGENT_NAME' to run.sh..."
  exit 1
fi