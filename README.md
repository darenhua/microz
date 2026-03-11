# microz

Fuzzy-find a file in a [z](https://github.com/agkozak/zsh-z)-tracked directory and open it in [micro](https://micro-editor.github.io/).

`microz <query>` jumps to the best-matching directory from your z history, lets you pick a file with fzf, and opens it in micro.

## Dependencies

These are peer dependencies -- install them separately:

- [zsh-z](https://github.com/agkozak/zsh-z) -- frecency-based directory jumper
- [fzf](https://github.com/junegunn/fzf) -- fuzzy finder
- [micro](https://micro-editor.github.io/) -- terminal text editor

## Install

### oh-my-zsh

```zsh
git clone https://github.com/USER/microz ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/microz
```

Then add `microz` to your plugins list in `~/.zshrc`:

```zsh
plugins=(git z microz)
```

### zinit

```zsh
zinit light USER/microz
```

### antigen

```zsh
antigen bundle USER/microz
```

### Manual

Clone the repo somewhere:

```zsh
git clone https://github.com/USER/microz ~/path/to/microz
```

Then source the plugin in your `~/.zshrc`:

```zsh
source ~/path/to/microz/microz.plugin.zsh
```

## Usage

```zsh
microz proj        # jump to your "projects" directory, pick a file, edit it
microz cool scroll  # matches against your z history for "cool scroll"
```

## Configuration

Customize fzf behavior by setting `MICROZ_FZF_OPTS`:

```zsh
export MICROZ_FZF_OPTS="--preview 'cat {}'"
```

Any flags in `MICROZ_FZF_OPTS` are passed directly to fzf.
