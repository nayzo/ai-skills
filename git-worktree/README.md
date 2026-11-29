# git-worktree

A Git worktree manager for **Claude Code**, **OpenCode**, **Cursor** and the plain shell.

## Why worktrees

Git worktrees let you work on several branches **at the same time**, without stashing or switching. Each worktree is an isolated directory that shares the same `.git` (objects, history, stash).

```
my-repo/
├── .git/                              ← shared
├── src/                               ← main
└── .worktrees/
    ├── feat/PROJ-1234/my-feature      ← independent branch
    └── fix/PROJ-5678/hotfix           ← another independent branch
```

## Layout

```
git-worktree/
├── worktree-manager.sh      ← Bash engine shared by every integration
├── install.sh               ← interactive installer (recommended)
├── claude-code/
│   └── SKILL.md             ← /git-worktree slash command for Claude Code
├── opencode/
│   └── plugin.ts            ← OpenCode plugin
├── cursor/
│   └── git-worktree.mdc     ← Cursor rules (.cursor/rules/)
├── INSTALL.md               ← manual installation per tool
└── README.md                ← this file
```

## Commands

| Command | Description |
|---|---|
| `create <branch> [from]` | Create a worktree (copies `.env` files, links `vendor`) and move into it |
| `migrate <branch> [from]` | Move uncommitted changes into a new worktree and move into it |
| `switch <branch\|main>` | Move to a worktree, or back to the main checkout |
| `list` | List every active worktree |
| `copy-env [branch]` | Copy `.env` files into an existing worktree |
| `cleanup` | Remove worktrees interactively (pick by number) |
| `update` | Update the script from GitHub |

## Quick install

```bash
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/install.sh | bash
```

The installer sets up:
- the script in `~/.local/share/git-worktree/`
- the `wt()` shell function in your rc file (bash, zsh or fish)
- the agent integration you choose (Claude Code, Cursor, OpenCode)

> `wt()` is a thin wrapper: after each command it reads `~/.local/share/git-worktree/.cd_path` to change directory in the current shell.
> `wt update` updates all the logic; the function in your rc file never needs to change.

See [INSTALL.md](./INSTALL.md) for manual installation per tool.
