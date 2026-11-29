# Git Worktree Manager: installation

## Recommended install (one line)

```bash
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/install.sh | bash
```

The interactive installer sets up:
1. the script in `~/.local/share/git-worktree/worktree-manager.sh`
2. the `wt()` shell function in your rc file (bash, zsh or fish)
3. the agent integration you choose (Claude Code, Cursor, OpenCode)

Check the installation:

```bash
source ~/.zshrc   # or ~/.bashrc
wt list
```

---

## Requirements

- Git 2.5 or later
- Bash
- curl (for the installer and `wt update`)

---

## Manual installation

### 1. Script

```bash
mkdir -p ~/.local/share/git-worktree
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/worktree-manager.sh \
  -o ~/.local/share/git-worktree/worktree-manager.sh
chmod +x ~/.local/share/git-worktree/worktree-manager.sh
```

### 2. Shell function (bash or zsh)

Add to `~/.zshrc` or `~/.bashrc`:

```bash
# Git Worktree Manager
wt() {
  local cd_path_file="$HOME/.local/share/git-worktree/.cd_path"
  rm -f "$cd_path_file"
  bash "$HOME/.local/share/git-worktree/worktree-manager.sh" "$@"
  local exit_code=$?
  [[ $exit_code -ne 0 ]] && return $exit_code
  local cd_path
  cd_path=$(cat "$cd_path_file" 2>/dev/null)
  if [[ -n "$cd_path" ]]; then
    rm -f "$cd_path_file"
    cd "$cd_path"
  fi
}
```

> **Why a function and not an alias?**
> An alias runs a subprocess, and its `cd` cannot change the parent shell.
> `wt()` reads the target path from `.cd_path` (written by the script) and runs `cd` in the current shell.
> All the logic lives in the script, so `wt update` is enough to update everything.

### 2b. Shell function (fish)

Add to `~/.config/fish/config.fish`:

```fish
# Git Worktree Manager
function wt
  set cd_path_file $HOME/.local/share/git-worktree/.cd_path
  rm -f $cd_path_file
  bash $HOME/.local/share/git-worktree/worktree-manager.sh $argv
  set exit_code $status
  test $exit_code -ne 0; and return $exit_code
  if test -f $cd_path_file
    set cd_path (cat $cd_path_file)
    rm -f $cd_path_file
    test -n "$cd_path"; and cd $cd_path
  end
end
```

---

## Agent integrations

### Claude Code

```bash
mkdir -p ~/.claude/commands ~/.claude/scripts/git-worktree
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/claude-code/SKILL.md \
  -o ~/.claude/commands/git-worktree.md
cp ~/.local/share/git-worktree/worktree-manager.sh ~/.claude/scripts/git-worktree/worktree-manager.sh
```

Usage in Claude Code:

```
/git-worktree create feat/PROJ-1234/my-feature
/git-worktree list
/git-worktree migrate feat/PROJ-1234/my-feature
```

### OpenCode

```bash
mkdir -p ~/.config/opencode/plugins/git-worktree
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/opencode/plugin.ts \
  -o ~/.config/opencode/plugins/git-worktree/plugin.ts
```

Add to `~/.config/opencode/config.json`:

```json
{
  "plugins": ["~/.config/opencode/plugins/git-worktree/plugin.ts"]
}
```

### Cursor

In each project (once):

```bash
mkdir -p .cursor/rules
curl -sSL https://raw.githubusercontent.com/nayzo/ai-skills/main/git-worktree/cursor/git-worktree.mdc \
  -o .cursor/rules/git-worktree.mdc
```

---

## Layout created in a project

```
my-repo/
├── .git/
├── src/
└── .worktrees/               ← ignored by Git automatically
    ├── feat/PROJ-1234/desc   ← isolated worktree
    │   ├── vendor -> ../../../../vendor  (symlink)
    │   ├── .env              (copied)
    │   └── src/              (branch checkout)
    └── fix/hotfix/           ← another worktree
```

## Update

```bash
wt update
```

Updates `worktree-manager.sh` from GitHub. The `wt()` function in your rc file does not need to change.
