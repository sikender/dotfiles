# dotfiles

> Strongly typed home directory.

Personal cross-platform (Linux & macOS) dotfiles managed with [chezmoi](https://www.chezmoi.io/) and [mise](https://mise.jdx.dev/).

## Stack

| Layer | Tool | Config |
| --- | --- | --- |
| Terminal | [Ghostty](https://ghostty.org/) | `~/.config/ghostty/config.ghostty` *(templated)* |
| Shell | [Fish](https://fishshell.com/) | `~/.config/fish/{config.fish,conf.d/,functions/}` |
| Prompt | [Starship](https://starship.rs/) | `~/.config/starship.toml` |
| History | [Atuin](https://atuin.sh/) | `~/.config/atuin/config.toml` *(via `ATUIN_CONFIG_DIR`)* |
| Tool Manager | [mise](https://mise.jdx.dev/) | `~/.config/mise/config.toml` |
| CLI Suite | `bat`, `delta`, `eza`, `fd`, `fzf`, `gh`, `jq`, `ripgrep`, `shellcheck`, `tlrc`, `zoxide` | Managed by `mise` |
| Editor | [micro](https://micro-editor.github.io/) | `~/.config/micro/settings.json` |
| Git | `git` + `delta` + `gh` | `~/.gitconfig` *(templated)*, `~/.config/gh/config.yml` |
| Peripherals | OpenLogi | `~/.config/openlogi/config.toml` |
| Session Env | systemd `environment.d` *(Linux)* | `~/.config/environment.d/10-dev-paths.conf` |
| Agent Config | Antigravity (`agy`) | `~/.gemini/{AGENTS.md,config/{rules,skills,agents}/}` |

## Bootstrap a New Machine

Install `chezmoi` and apply this repo directly into `~/Projects/dotfiles`:

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --source ~/Projects/dotfiles --apply <your-github-username>
```

On first apply, the bootstrap hooks automatically:
1. Install `mise` if missing (`run_once_before_10-install-mise.sh`).
2. Write all dotfiles (templating OS-specific paths in `.gitconfig` and `config.ghostty`).
3. Run `mise install --yes` whenever `dot_config/mise/config.toml` changes (`run_onchange_after_20-mise-install.sh.tmpl`).
4. Trigger `mise`'s `[hooks] postinstall` to regenerate Fish completions via `update-completions`.

After `fish` is installed on a new machine, run once to also index system man pages:

```fish
update-completions --man
```

## Day-to-Day Workflow

```fish
# Preview pending changes
chezmoi diff

# Pull local edits (e.g. after `mise use -g` or OpenLogi GUI tweaks) back into the repo
chezmoi re-add

# Apply repo changes to $HOME
chezmoi apply

# Jump into the dotfiles repo to commit & push
chezmoi cd

# Upgrade all mise tools (automatically refreshes Fish completions via postinstall hook)
mise upgrade
```

## Layout & Guardrails

- **Cross-platform templates:** `dot_gitconfig.tmpl` and `dot_config/ghostty/config.ghostty.tmpl` adapt paths and OS-specific options (`darwin` vs `linux`). `.chezmoiignore` skips `README.md` everywhere and `.config/environment.d/**` on non-Linux hosts.
- **Intentionally untracked:** secrets/auth (`~/.config/gh/hosts.yml`, `~/.ssh/*`, `~/.atuin/data/key`), shell history DBs (`~/.atuin/`, `~/.local/share/fish/fish_history`), runtime locks/caches (`~/.config/openlogi/*.lock`, `~/.local/share/mise/`), generated Fish completions (`~/.config/fish/completions/`), and Antigravity runtime/session state (`~/.gemini/antigravity*`).
