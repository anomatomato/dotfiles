# My dotfiles

Configuration files for my Linux machines (Ubuntu/Debian), managed with
[GNU Stow](https://www.gnu.org/software/stow/).

Every top-level directory is a Stow **package**: one program per directory, laid
out the way its files should appear in `$HOME`. For example, `nvim/.config/nvim/`
gets linked to `~/.config/nvim/`. `install.sh` links the packages for a machine
profile (`laptop` or `server`).

## Repository layout

```text
dotfiles/
├── install.sh          # links packages for a profile
├── restructure.sh      # one-time migration from the old `stow .` layout
├── zsh/.zshrc          # package "zsh"  -> ~/.zshrc
├── nvim/.config/nvim/  # package "nvim" -> ~/.config/nvim/
└── ...
```

Files in the repository root (`README.md`, the scripts) are never linked. Only
the packages named in `install.sh` are.

## Packages

### Common (laptop + server)

| Package     | Target                 | What it is                                                |
| ----------- | ---------------------- | --------------------------------------------------------- |
| `zsh`       | `~/.zshrc`             | Zsh with Oh My Zsh, fzf-tab, zoxide, mise                 |
| `p10k`      | `~/.p10k.zsh`          | Powerlevel10k prompt                                      |
| `git`       | `~/.gitconfig`         | Git with delta as pager, nvim as editor and merge tool    |
| `tmux`      | `~/.config/tmux/`      | tmux with TPM plugins (`tmux-ssh.conf` for servers)       |
| `lazy-tmux` | `~/.config/lazy-tmux/` | Save and restore tmux sessions                            |
| `mise`      | `~/.config/mise/`      | Tool list for servers (neovim, tmux, fzf, yazi, eza, ...) |
| `nvim`      | `~/.config/nvim/`      | Neovim, based on LazyVim                                  |
| `yazi`      | `~/.config/yazi/`      | Yazi file manager                                         |
| `just`      | `~/.config/just/`      | Global justfile (TaskNotes timer logs)                    |
| `bin`       | `~/.local/bin/`        | Shell scripts (`fzf-git.sh`)                              |

### Laptop only

| Package       | Target                                     | What it is                                                    |
| ------------- | ------------------------------------------ | ------------------------------------------------------------- |
| `topgrade`    | `~/.config/topgrade.d/`                    | System-wide updates                                           |
| `ptpython`    | `~/.config/ptpython/`                      | Python REPL                                                   |
| `opencode`    | `~/.config/opencode/`                      | OpenCode agents, skills, plugins                              |
| `cortexkit`   | `~/.config/cortexkit/`                     | Magic Context and AFT config for OpenCode                     |
| `ghostty`     | `~/.config/ghostty/`                       | Ghostty terminal and Tokyo Night themes                       |
| `i3`          | `~/.config/i3/`                            | i3 window manager                                             |
| `rofi`        | `~/.config/rofi/`, `~/.config/rofimoji.rc` | Launcher and emoji picker                                     |
| `pipewire`    | `~/.config/pipewire/`                      | Audio                                                         |
| `sioyek`      | `~/.config/sioyek/`                        | PDF viewer                                                    |
| `tridactyl`   | `~/.config/tridactyl/`                     | Vim keybindings for Firefox                                   |
| `hints`       | `~/.config/hints/`                         | Keyboard-driven clicking                                      |
| `bin-desktop` | `~/.local/bin/`                            | Desktop scripts (screen extend, iPad display, rofi-bluetooth) |

## Requirements

### Minimum

```sh
sudo apt install git stow
```

### Used by the configs

The configs expect these tools. Without them, things still link, but the
shell or editor will print errors on startup.

- [Oh My Zsh](https://ohmyz.sh/) with the plugins listed in `.zshrc`
  (`zsh-autosuggestions`, `fzf-tab`, `you-should-use`, `autoupdate`) and the
  [Powerlevel10k](https://github.com/romkatv/powerlevel10k) theme
- [mise](https://mise.jdx.dev/), which installs most CLI tools:

  ```sh
  curl https://mise.run | sh
  ```

  On a server, `config-ssh.toml` lists the tools to install. mise does not load
  that file name on its own, so point it at the file explicitly:

  ```sh
  MISE_CONFIG_FILE=~/.config/mise/config-ssh.toml mise install
  ```

- [TPM](https://github.com/tmux-plugins/tpm) for tmux plugins:

  ```sh
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
  ```

  Then press `prefix + I` inside tmux.

- `git-lfs`, `delta` (installed by mise)

## Installation

Clone the repository into `$HOME`:

```sh
git clone git@github.com:anomatomato/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Preview what would be linked (dry run):

```sh
./install.sh laptop -n
```

Then link for real:

```sh
./install.sh laptop   # desktop/laptop: everything
./install.sh server   # remote machines: shell + CLI tools only
```

`install.sh` runs `stow --restow`, so it is safe to run again after adding,
moving or deleting files. Links to files that no longer exist are removed.

### Conflicts with existing files

Stow refuses to overwrite real files. If `~/.zshrc` already exists, you get a
conflict error. Either move the file away:

```sh
mv ~/.zshrc ~/.zshrc.bak
```

or adopt it into the repository and review the difference with git:

```sh
stow --adopt --target="$HOME" zsh
git diff
```

`--adopt` replaces the repository file with your local one, so check `git diff`
before committing.

## Everyday usage

### Edit a config

Edit the file as usual (`~/.config/nvim/...`, `~/.zshrc`). It is a symlink into
this repository, so the change shows up in `git status` right away.

### Add a new program

```sh
mkdir -p ~/dotfiles/foo/.config
mv ~/.config/foo ~/dotfiles/foo/.config/
```

Add `foo` to `common` or the `laptop` list in `install.sh`, then run
`./install.sh laptop`.

### Remove a package

```sh
stow -D --target="$HOME" foo
```

Then remove it from `install.sh`.

### Check where a file comes from

```sh
readlink -f ~/.zshrc
```

## Notes

- Secrets do not belong in this repository. `.zshrc` sources `~/.zsh_secrets`
  if it exists. Keep that file local.
- `git/.gitconfig` includes `~/.gitconfig-uni` for repositories under the
  university directory. That file is not part of the repository.
- `tmux/.config/tmux/tmux-ssh.conf` is a lighter tmux config for remote
  servers. Its header says to copy it over `~/.config/tmux/tmux.conf`, but on a
  stowed machine that file is a symlink into the repository, so copying would
  overwrite the laptop config. Load it explicitly instead:
  `tmux -f ~/.config/tmux/tmux-ssh.conf`.

## References

- [GNU Stow Manual](https://www.gnu.org/software/stow/manual/stow.html)
- [Dotfiles GitHub Repository](https://github.com/anomatomato/dotfiles)
- [YouTube Tutorial (Dreams of Autonomy)](https://www.youtube.com/watch?v=y6XCebnB9gs)
