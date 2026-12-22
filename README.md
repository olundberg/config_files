# Config Files

Personal dotfiles and tool configurations for Linux (`neovim`, `yazi`, `tmux`, etc.).

## Quick Setup Map

| Tool | Source in this repo | Target path |
| --- | --- | --- |
| **Neovim** | `neovim/init.vim` | `~/.config/nvim/init.vim` |
| **Yazi** | `yazi/{init.lua,yazi.toml,keymap.toml,package.toml}` + `yazi/plugins/subrepo-git.yazi/` | `~/.config/yazi/` |
| **Tmux** | `tmux/tmux.conf` | `~/.tmux.conf` |
| **Ranger** *(legacy)* | `ranger/rc.conf` | `~/.config/ranger/rc.conf` |

---

## Neovim

Requires **Neovim >= 0.10** (tested on v0.11) and `curl` / `git`. See [neovim/README.md](./neovim/README.md) for the full plugin and keymap list.

### Install / Sync from a local clone
```bash
# 1. Install vim-plug (if not already installed)
PLUG_VIM="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/autoload/plug.vim"
if [ ! -f "$PLUG_VIM" ]; then
  curl -fsSL --create-dirs -o "$PLUG_VIM" \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# 2. Copy config
mkdir -p ~/.config/nvim
cp -f neovim/init.vim ~/.config/nvim/init.vim

# 3. Install all plugins headlessly and verify config loads cleanly
nvim --headless +'PlugInstall --sync' +qa
nvim -u ~/.config/nvim/init.vim --headless +qa
```

### Install / Sync directly from GitHub (no clone needed)
```bash
curl -fsSL --create-dirs -o "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/autoload/plug.vim" \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
mkdir -p ~/.config/nvim
curl -fsSL https://raw.githubusercontent.com/olundberg/config_files/master/neovim/init.vim \
  -o ~/.config/nvim/init.vim
nvim --headless +'PlugInstall --sync' +qa
```

---

## Yazi

See [yazi/README.md](./yazi/README.md) for full details (header Conda/Git branch, `git.yazi`, `subrepo-git.yazi`, bottom status bar modified date, and Neovim integration).

### One-Liner Install (installs Yazi, configs, plugins, and Neovim integration)
```bash
curl -fsSL https://raw.githubusercontent.com/olundberg/config_files/master/yazi/install.sh | bash
```
Or from a local clone:
```bash
bash yazi/install.sh
```

### Manual Sync (from a local clone)
```bash
mkdir -p ~/.config/yazi/plugins
cp -f yazi/init.lua yazi/yazi.toml yazi/keymap.toml yazi/package.toml ~/.config/yazi/
cp -rf yazi/plugins/subrepo-git.yazi ~/.config/yazi/plugins/
ya pkg install
```

---

## Tmux

```bash
cp -f tmux/tmux.conf ~/.tmux.conf
```

## Ranger (legacy)

```bash
mkdir -p ~/.config/ranger
cp -f ranger/rc.conf ~/.config/ranger/rc.conf
```
