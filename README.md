# linux_configs

My terminal and app setup (zsh, tmux, neovim, kitty, Mac apps) for macOS on Apple
Silicon. Everything is declared in one file,
[`dotfiles/.config/mise/config.toml`](dotfiles/.config/mise/config.toml), and
applied by [mise](https://mise.jdx.dev):

| Section | What it does |
|---|---|
| `[tools]` | CLI tools and language runtimes (`mise install`) |
| `[bootstrap.packages]` | Homebrew formulae (`brew:`) and casks/apps/fonts (`brew-cask:`), installed by mise directly; Homebrew itself is never installed |
| `[dotfile_groups.home]` | Stow-style: every file in `dotfiles/` is symlinked to the same path under `~` |
| `[tasks.bootstrap]` | Installs tmux plugins (TPM) and neovim plugins (vim-packager) |

## New machine

```sh
# 1. Xcode command line tools (git, compilers)
xcode-select --install

# 2. mise
curl https://mise.run | sh            # installs ~/.local/bin/mise

# 3. this repo (needs a GitHub SSH key, or clone over https)
mkdir -p ~/src && git clone git@github.com:nocode99/linux_configs.git ~/src/linux_configs

# 4. link the mise config by hand once; it's what declares everything else
mkdir -p ~/.config/mise
ln -s ~/src/linux_configs/dotfiles/.config/mise/config.toml ~/.config/mise/config.toml
~/.local/bin/mise trust ~/.config/mise/config.toml

# 5. homebrew prefix: mise asks for sudo once to create /opt/homebrew and
#    chown it to you, then installs everything as your user
# 6. install everything
cd ~/src/linux_configs && ~/.local/bin/mise bootstrap   # or: make install

# 7. open a new shell (kitty); zinit plugins install on first launch
```

Preview first with `make preview`; check drift with `make status`.

If `~/.zshrc` (or any other dotfile) already exists as a regular file,
`mise dot apply` stops on the conflict; move it aside and re-run.

## Day to day

| Task | Command |
|---|---|
| Add a dotfile | put it under `dotfiles/` at its home-relative path, then `mise dot apply` |
| Add a CLI tool | `mise use -g <tool>` (writes to the repo config through the symlink) |
| Add a brew formula / app | `mise bootstrap packages use brew:<name>` / `brew-cask:<name>` |
| Upgrade tools | `mise upgrade` |
| Upgrade brew packages | `mise bootstrap packages upgrade` |
| Update tmux plugins | `prefix + U` in tmux |
| Update nvim plugins | `:PackagerUpdate` in nvim |

## Notes

- `.zshrc` runs `mise activate` uncached on purpose: its output embeds the
  current `$PATH`, so caching it with evalcache freezes PATH.
- There is no `brew` binary; `.zshrc` sets up the `/opt/homebrew` paths that
  `brew shellenv` would have.
- `CLOUDSDK_PYTHON` is set in the mise config because gcloud's installer
  otherwise picks up macOS's python 3.9 and fails.
