# Handoff: microz zsh plugin

## Context

The user built a zsh function called `microz` that combines `z` (zsh-z directory jumper) + `fzf` (fuzzy file picker) + `micro` (terminal editor). It currently lives in their `~/.zshrc` at lines 112-125. The goal is to extract it into a standalone zsh plugin repo so others can install it.

## Working directory

The user will scaffold an empty repo at some path with this structure:

```
microz/
├── microz.plugin.zsh
├── README.md
└── LICENSE
```

All three files will exist but be empty. Your job is to implement `microz.plugin.zsh` and `README.md`. Leave `LICENSE` alone (user will pick their own).

## What to implement

### `microz.plugin.zsh`

1. Add the Zsh Plugin Standard preamble for reliable path resolution:
   ```zsh
   0="${ZERO:-${${0:#$ZSH_ARGZERO}:-${(%):-%N}}}"
   0="${${(M)0:#/*}:-$PWD/$0}"
   ```

2. Add dependency checks that run on source (warn, don't block):
   - Check `zshz` function exists (via `(( $+functions[zshz] ))`)
   - Check `fzf` is in PATH
   - Check `micro` is in PATH
   - Print a warning for any missing dep, e.g. `"microz: 'fzf' not found. Install it with: brew install fzf"`

3. Implement the `microz()` function:
   ```zsh
   microz() {
     local dir
     dir=$(zshz -e "$@" 2>&1)
     if [[ -z "$dir" || ! -d "$dir" ]]; then
       echo "microz: no match for '$*'"
       return 1
     fi
     local file
     file=$(find "$dir" -type f -not -path '*/.*' 2>/dev/null | fzf ${MICROZ_FZF_OPTS} --prompt="$dir > ")
     if [[ -n "$file" ]]; then
       micro "$file"
     fi
   }
   ```
   - Note: `${MICROZ_FZF_OPTS}` (unquoted) lets users pass extra fzf flags via env var

### `README.md`

Write a clean README with these sections:

1. **Title + one-liner**: `microz` — fuzzy-find a file in a z-tracked directory and open it in micro
2. **Dependencies** (peer deps, user must install separately):
   - [zsh-z](https://github.com/agkozak/zsh-z) — frecency-based directory jumper
   - [fzf](https://github.com/junegunn/fzf) — fuzzy finder
   - [micro](https://micro-editor.github.io/) — terminal text editor
3. **Install** — instructions for each method:
   - **oh-my-zsh**: `git clone https://github.com/USER/microz ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/microz` then add `microz` to `plugins=()` in `.zshrc`
   - **zinit**: `zinit light USER/microz`
   - **antigen**: `antigen bundle USER/microz`
   - **manual**: `git clone` the repo somewhere, then `source /path/to/microz/microz.plugin.zsh` in `.zshrc`
4. **Usage**: `microz <query>` — examples like `microz proj`, `microz cool scroll`
5. **Configuration**: `export MICROZ_FZF_OPTS="--preview 'cat {}'"` or similar to customize fzf behavior

Use `USER` as a placeholder for the GitHub username throughout.

### Post-implementation

After implementing the plugin files, update the user's `~/.zshrc`:
- Remove the inline `microz()` function (lines 112-125, the block starting with `# microz:` comment through the closing `}`)
- Add `microz` to the existing `plugins=(git z)` line so it becomes `plugins=(git z microz)`

This assumes the user clones the repo into their oh-my-zsh custom plugins dir. If the scaffolded directory is NOT inside `${ZSH_CUSTOM}/plugins/`, skip the `.zshrc` changes and just note what the user needs to do manually.

## What NOT to do

- Don't touch `LICENSE`
- Don't add unnecessary files (no Makefile, no tests, no CI)
- Don't over-engineer the function — keep it minimal
- Don't use emojis in any files
