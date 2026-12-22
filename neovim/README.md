# Neovim Configuration

Configuration file: [`init.vim`](./init.vim) → install to `~/.config/nvim/init.vim`.

## Prerequisites
- **Neovim >= 0.10** (tested on v0.11; required by `csvview.nvim` and `which-key.nvim`)
- `git`, `curl`, and a C compiler (`gcc` / `cc`, for `nvim-treesitter` parsers)
- Optional: `yazi` (for `yazi.nvim`), `ripgrep` (`rg`, for faster project search — falls back to `git grep` / `grep`), `python3` / `pynvim` (for Python workflows)

## Installation / Sync

```bash
# 1. Ensure vim-plug is installed
PLUG_VIM="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/autoload/plug.vim"
if [ ! -f "$PLUG_VIM" ]; then
  curl -fsSL --create-dirs -o "$PLUG_VIM" \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# 2. Copy init.vim
mkdir -p ~/.config/nvim
cp -f init.vim ~/.config/nvim/init.vim

# 3. Install plugins and verify startup
nvim --headless +'PlugInstall --sync' +qa
nvim -u ~/.config/nvim/init.vim --headless +qa
```

## Included Plugins (`vim-plug`)
- **`mikavilpas/yazi.nvim`** (+ `nvim-lua/plenary.nvim`) — Yazi file explorer inside Neovim (replaces `netrw` and `:Explore`/`:Ex`)
- **`hat0uma/csvview.nvim`** — visual CSV/TSV column alignment with `│` borders and 9-color rainbow column highlighting (non-destructive)
- **`folke/which-key.nvim`** — interactive keymap popup on `<Space>` with grouped menus (`Find`, `Git`, `Code & Directory`)
- **`junegunn/fzf` + `junegunn/fzf.vim`** — fuzzy finder for files, project text search, buffers, recent files, and lines
- **`lewis6991/gitsigns.nvim`** — git diff signs in the gutter, hunk preview/stage/reset, and inline git blame
- **`nvim-treesitter/nvim-treesitter`** — accurate syntax highlighting for Python, Lua, Bash, JSON, YAML, TOML, Markdown, and Vim
- **`windwp/nvim-autopairs`** — auto-close brackets and quotes in Insert mode
- **`prabirshrestha/vim-lsp` + `mattn/vim-lsp-settings` + `asyncomplete.vim`** — LSP and completion

## Keymaps (`<Leader>` = `Space`)
Press **`Space`** and pause briefly to open the interactive Which-Key popup menu.

| Key | Action |
| --- | --- |
| `kj` *(Insert)* | Escape to Normal mode |
| `Space` *(pause)* | Open Which-Key leader menu (`Space` or `Esc` to close) |
| `Space` `?` | Show all keymaps (Which-Key) |
| `Space` `e` *(also `Space` `n` / `Space` `-`)* | Open Yazi file explorer at current file |
| `Alt+f` (`<M-f>`) | Toggle last Yazi session |
| `Space` `t` | Toggle CSV table view (colors + alignment) |
| `Space` `w` | Switch between splits (`Ctrl+w w`) |
| `Space` `h` | Clear search highlight |
| `Space` `f` `f` | Find files (`fzf`) |
| `Space` `f` `g` | Search text in project (`rg` / `git grep` / `grep`) |
| `Space` `f` `b` | Open buffers (`fzf`) |
| `Space` `f` `r` | Recent files (`fzf`) |
| `Space` `f` `l` | Search lines in current file (`fzf`) |
| `Space` `g` `p` | Preview git hunk diff |
| `Space` `g` `s` | Stage git hunk |
| `Space` `g` `r` | Reset git hunk |
| `Space` `g` `b` | Toggle inline git blame |
| `Space` `g` `n` / `Space` `g` `N` | Next / Previous git change |
| `Space` `c` `w` | Open Yazi in working directory |
| `Space` `c` `d` | Show LSP diagnostics |
| `Space` `c` `f` | Format document (LSP) |
| `F5` *(Python)* | Save & run current Python file |
| `F6` *(Python)* | Save current file |
| `F5` *(LaTeX)* | Save & compile LaTeX with `pdflatex` |
