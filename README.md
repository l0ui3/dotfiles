# dotfiles

Shell setup for a fresh macOS install.

## Install

```sh
git clone https://github.com/l0ui3/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

The script is safe to re-run. It:

1. Installs Homebrew if it is missing.
2. Installs everything in `Brewfile`.
3. Symlinks the configs into place, moving any existing file to `<name>.backup.<timestamp>`.

| Repo file                | Linked to                  |
| ------------------------ | -------------------------- |
| `zsh/zshrc`              | `~/.zshrc`                 |
| `starship/starship.toml` | `~/.config/starship.toml`  |

## What you get

- **Herdr** terminal app.
- **Starship** prompt, tokyo-night preset, with the current kube context and namespace.
- **zsh-autosuggestions** and **zsh-syntax-highlighting**.
- **fzf**: Ctrl-R history, Ctrl-T files, Alt-C change directory.
- **zoxide**: `z <part of a directory name>`.
- **kubectl** completion with a `k` alias, plus **kubectx** / **kubens**.
- 100,000-line shared, deduplicated history and a case-insensitive completion menu.

## Notes

- The prompt uses Nerd Font glyphs. Herdr, the terminal installed by the `Brewfile`, shows them without extra setup; other terminals may need a Nerd Font.
- Put machine-specific settings in `~/.zshrc.local`; it is sourced if present and is not tracked.
- The previous setup is kept on the `v1` branch.
