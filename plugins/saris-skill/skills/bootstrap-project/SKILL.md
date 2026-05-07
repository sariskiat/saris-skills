---
name: bootstrap-project
description: Bootstrap the ralph AFK loop infrastructure into the current project. Creates ralph/, issues/, and issues/done/ from the saris-skill templates. Use at the start of any project that needs AFK implementation loops.
---

# Bootstrap Project

Set up the ralph AFK loop infrastructure in the current working directory.

## Steps

Run these commands:

```bash
PLUGIN=/Users/saris.kia.adm/.claude/plugins/cache/local/saris-skill/2.0.0

cp -r "$PLUGIN/templates/ralph/" ralph/
chmod +x ralph/once.sh ralph/afk.sh ralph/review.sh
mkdir -p issues/done
touch issues/done/.gitkeep
```

## Agent Prerequisites

The ralph shell scripts use `--agent ralph-supervisor`, `--agent ralph-implementer`, and `--agent ralph-reviewer`. These agent definition files must exist in `~/.claude/agents/` before running ralph.

Check they are present:
```bash
ls ~/.claude/agents/ralph-*.md
```

If missing, they ship with the plugin:
```bash
# These are user-level agents (available in all projects)
# permissionMode is set in frontmatter so they cannot live in the plugin itself
ls $PLUGIN/templates/agents/
```

## After Running

- `ralph/once.sh` — single AFK run: `bash ralph/once.sh`
- `ralph/afk.sh <n>` — looped AFK run (n iterations, Docker): `bash ralph/afk.sh 5`
- `ralph/review.sh` — two parallel Opus reviewers (run in fresh session): `bash ralph/review.sh`
- `issues/` — drop Kanban issue files here (use `/prd-to-issues` to generate them)
- `issues/done/` — completed issues land here

## Customisation Reminder

`ralph/afk.sh` defaults to `pytest` and `ruff` in the supervisor's quality gate instructions. If this project uses different commands, update `~/.claude/agents/ralph-supervisor.md` before running.
