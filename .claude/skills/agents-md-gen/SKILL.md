---
name: agents-md-gen
description: Generate AGENTS.md to document repository structure and skills
---

# Agents MD Generator

## When to Use
- After creating a new skill
- When the repository structure changes
- At the start of a new project to map the landscape

## Instructions
1. Run the generator script: `python scripts/generate_agents_md.py`
2. Review the generated `AGENTS.md` in the root directory.

## Validation
- [ ] `AGENTS.md` exists in the root.
- [ ] All folders in `.claude/skills/` are listed.
