# Neovim Configuration

Configuration file: [`init.vim`](./init.vim) → install to `~/.config/nvim/init.vim`.

## Prerequisites
- **Neovim >= 0.10** (required by `csvview.nvim` and `which-key.nvim`)
- `git`, `curl`
- Optional: `yazi` (for `yazi.nvim`), `python3` / `pynvim` (for Python workflows)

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
- **`folke/which-key.nvim`** — interactive keymap popup on `<Space>` (with `expand = 5`)
- **`junegunn/fzf` + `junegunn/fzf.vim`** — fuzzy finder (`:Files`, `:Maps`, `:Commands`, etc.)
- **`prabirshrestha/vim-lsp` + `mattn/vim-lsp-settings` + `asyncomplete.vim`** — LSP and completion
- **`APZelos/blamer.nvim`** — inline git blame
- **`preservim/nerdtree`** — file tree

## Keymaps (`<Leader>` = `Space`)
| Key | Action |
| --- | --- |
| `kj` *(Insert)* | Escape to Normal mode |
| `Space` *(pause)* | Open Which-Key leader menu (`Space` or `Esc` to close) |
| `Space` `?` | Show all keymaps (Which-Key) |
| `Space` `e` / `Space` `n` / `Space` `-` | Open Yazi file explorer at current file |
| `Space` `c` `w` | Open Yazi in working directory |
| `Alt+f` (`<M-f>`) | Toggle last Yazi session |
| `Space` `t` | Toggle CSV table view (colors + alignment) |
| `F5` *(Python)* | Run current Python file |
| `F6` *(Python)* | Save current file |
| `F5` *(LaTeX)* | Compile LaTeX with `pdflatex` |
