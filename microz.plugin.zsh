# microz - fuzzy-find a file in a z-tracked directory and open it in micro

0="${ZERO:-${${0:#$ZSH_ARGZERO}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-$PWD/$0}"

# Dependency checks
if (( ! $+functions[zshz] )); then
  print "microz: 'zshz' function not found. Install zsh-z: https://github.com/agkozak/zsh-z" >&2
fi
if (( ! $+commands[fzf] )); then
  print "microz: 'fzf' not found. Install it with: brew install fzf" >&2
fi
if (( ! $+commands[micro] )); then
  print "microz: 'micro' not found. Install it with: brew install micro" >&2
fi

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
