dotfiles
========

Shell, git, vim and tmux settings for bash and zsh. Works on:

- **macOS** (zsh, plus Homebrew's bash)
- **Linux**, including **WSL**
- **Windows** with **Git Bash**

## Install

### macOS, Linux and WSL

`link` symlinks each file in `link/` into your home folder as a dotfile, and
each folder in `config/` into `~/.config`, so a `git pull` updates them. `copy`
copies them instead. Either way, files that are
already there are moved to `~/.dotfiles/backups/` first.

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/kal444/dotfiles/master/bin/bootstrap)" -- link
```

OR

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/kal444/dotfiles/master/bin/bootstrap)" -- copy
```

Running the same command again pulls the latest changes.

### Windows (Git Bash)

From a Command Prompt, with git installed:

```bat
git clone https://github.com/kal444/dotfiles.git %USERPROFILE%\.dotfiles
%USERPROFILE%\.dotfiles\bin\bootstrap.cmd
%USERPROFILE%\.dotfiles\bin\bootstrap-windows-extra.cmd
```

Folders are linked with junctions and files with hard links, so no Developer
Mode is needed. Git replaces files rather than editing them, so **run
`bootstrap.cmd` again after each `git pull`** to refresh the hard-linked files.
`bootstrap-windows-extra.cmd` sets up `_vimrc` and `_curlrc` for Windows
programs outside Git Bash.

## After installing

### Packages

The shell setup uses these tools when they are installed and skips them
quietly when they aren't:

| Tool | What it adds |
|---|---|
| [mise](https://mise.jdx.dev) | Node, Ruby and Go versions per project |
| [fzf](https://github.com/junegunn/fzf) 0.48+ | Ctrl-R history search, Ctrl-T file search, Alt-C cd, `**<Tab>` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | `z <part of a path>` to jump to a folder you've used |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | fast search, also used by vim's `:grep` |
| zsh-autosuggestions, zsh-syntax-highlighting, zsh-completions | zsh extras |

- **macOS:** `brew bundle --file ~/.dotfiles/Brewfile` installs everything in
  the Brewfile. `bin/dot-init-macOS` applies the macOS system settings.
- **Linux and WSL:** install them with your package manager, e.g.
  `sudo apt install zsh fzf zoxide ripgrep zsh-autosuggestions zsh-syntax-highlighting`.
  Older distros ship an fzf older than 0.48; get a newer one from the fzf
  releases page if so. mise has its own install instructions.
- **Windows:** `winget install junegunn.fzf ajeetdsouza.zoxide BurntSushi.ripgrep.MSVC`.

### Vim plugins

Vim installs its plugins with [vim-plug](https://github.com/junegunn/vim-plug)
the first time it starts. To update them later, run `:PlugUpdate` in Vim, or:

```sh
~/.dotfiles/bin/dot-init-vim-plugins
```

On Windows, run `bin\dot-init-vim-plugins.cmd`. The plugin list is in
`link/vim/vimrc.bundles`.

### ~/.config

Each folder in `config/` is linked to `~/.config/<name>` by bootstrap (as a
junction on Windows): bat, git, Ghostty, htop, i3, mintty (Git Bash's terminal), mise,
Neovim, tmux, WezTerm and Zellij. Bootstrap also moves aside the `~/.gitconfig`,
`~/.tmux.conf` and other links earlier versions put in the home folder. On
Windows, bat reads `%APPDATA%\bat\config` and Neovim `%LOCALAPPDATA%\nvim`;
bootstrap links Neovim there too.

### Neovim

Neovim has its own config in `config/nvim`, linked to `~/.config/nvim` (on
Windows, `%LOCALAPPDATA%\nvim`). It keeps the same options and key mappings as
the Vim setup, with Neovim plugins managed by
[lazy.nvim](https://github.com/folke/lazy.nvim), which installs itself and the
plugins the first time Neovim starts. `:Lazy` shows them; `:Lazy sync` updates
them. Language servers are installed with `:Mason`.

Vim and Neovim don't share settings, so either can be used.

### Local settings

Settings for one machine go in files that aren't part of the repo. Templates
are in `templates/`.

| File | For |
|---|---|
| `~/.gitconfig.local` | your git name and email, credential helper, proxy |
| `~/.shell.flags` | `DISABLE_*` switches to turn off mise, fzf, zoxide, the git prompt or the zsh extras |
| `~/.bashrc.local`, `~/.zshrc.local` | anything else for bash or zsh, loaded last |
| `~/.vim/vimrc.local`, `~/.vim/vimrc.bundles.local` | extra vim settings and plugins |

For example:

```sh
cp ~/.dotfiles/templates/gitconfig.local ~/.gitconfig.local
cp ~/.dotfiles/templates/shell.flags ~/.shell.flags
```

### WSL

WSL adds every Windows `PATH` entry (under `/mnt/c/...`) by default, which slows
down looking up commands. To turn it off, add this to `/etc/wsl.conf` and run
`wsl --shutdown`:

```ini
[interop]
appendWindowsPath = false
```
