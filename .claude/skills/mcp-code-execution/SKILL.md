---
name: mcp-code-execution
description: Execute complex logic via local Python scripts to ensure accuracy
---

# MCP Code Execution Skill

## When to Use
- Performing complex math or data transformations.
- Interacting with local filesystems or APIs that require specific authentication.
- Verifying system states where CLI output is too verbose.

## Instructions
1. Define the logic in a temporary script: `scripts/temp_task.py`
2. Execute using the runner: `python scripts/executor.py scripts/temp_task.py`
3. Capturing the JSON output for the next step.

## Validation
- [ ] Script exits with code 0.
- [ ] Output is valid JSON.
