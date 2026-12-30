# ==============================================================================
# Fish Shell Entry Point
# Location: ~/.config/fish/config.fish
#
# This setup is modular. Fish automatically loads files in this order:
#   1. conf.d/*.fish      — numbered modules loaded alphabetically:
#        00-env.fish        greeting, PATH (~/.local/bin, ~/.cargo/bin), EDITOR, RIPGREP/ATUIN paths, SSH
#        10-mise.fish       mise activation (interactive hooks / non-interactive shims)
#        20-tools.fish      bat manpager, fzf opts, starship, zoxide, fzf, atuin
#        30-shortcuts.fish  abbreviations & eza/bat wrappers
#      Add new topic modules here (e.g. 40-git.fish, 50-docker.fish, 90-local.fish).
#   2. config.fish        — this file (keep lean; quick experiments or overrides).
#
# Autoloaded on demand (zero startup cost):
#   - functions/          — custom commands (one function per <name>.fish file)
#   - completions/        — Tab completions (e.g. mise.fish, gh.fish)
#   - themes/             — Fish syntax color themes (`fish_config theme`)
# ==============================================================================
