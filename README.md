# ai-skills

[![CI](https://github.com/nayzo/ai-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/nayzo/ai-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Skills and tools that make coding agents work better on real projects, for **Claude Code**, **Cursor** and **OpenCode**.

Each skill ships with the same engine for every agent, so a team can mix tools and keep one workflow.

## Skills

| Skill | What it does | Agents |
|---|---|---|
| [git-worktree](git-worktree/) | Runs several coding agents (or several tasks) in parallel, each in its own isolated Git worktree, with `.env` files copied and the current shell moved into the new worktree | Claude Code, Cursor, OpenCode, plain shell |

## Quick start

```bash
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/install.sh | bash
```

The installer sets up the `wt` shell command and, if you want, the integration for your coding agent. Then:

```bash
wt create feat/PROJ-123/search-api   # new branch in .worktrees/, .env copied, shell moved there
wt list                              # every active worktree
wt switch main                       # back to the main checkout
wt cleanup                           # remove finished worktrees
```

In Claude Code, the same commands are available as `/git-worktree create feat/PROJ-123/search-api`.

## Why parallel worktrees for agents

An agent that edits the main checkout blocks everything else: you cannot review, run another agent or fix a bug without stashing its work. A worktree gives each task its own directory and branch on top of the same repository, so agents work side by side and every change stays reviewable on its own branch.

## Requirements

- Git 2.5 or later
- Bash (macOS and Linux), zsh or fish for the `wt` function
- curl for the installer and `wt update`

## Documentation

- [git-worktree/README.md](git-worktree/README.md): commands and how it works
- [git-worktree/INSTALL.md](git-worktree/INSTALL.md): manual installation per agent and shell

## Contributing

Issues and pull requests are welcome. Scripts must pass [ShellCheck](https://www.shellcheck.net/), which the CI runs with the smoke tests on Linux and macOS.

## License

[MIT](LICENSE)

## Author

**Ala Eddine Khefifi**, Software Architect and Tech Lead · [GitHub](https://github.com/nayzo) · [LinkedIn](https://www.linkedin.com/in/alaeddinekhefifi/) · alakfpro@gmail.com
