# ==============================================================================
# Core Environment & PATH (loaded first via 00-* prefix)
# Location: ~/.config/fish/conf.d/00-env.fish
# ==============================================================================

# Disable Fish's default startup greeting
set -g fish_greeting

# Ensure Cargo and user-local binaries are on PATH before mise & tool checks.
# Order here (combined with 10-mise.fish) yields: mise > ~/.local/bin > ~/.cargo/bin > /usr/bin.
# `fish_add_path` is idempotent, so reloading Fish won't duplicate PATH entries.
if test -d "$HOME/.cargo/bin"
    fish_add_path -g "$HOME/.cargo/bin"
end
fish_add_path -g "$HOME/.local/bin"

# Default editor used by git, gh, sudoedit, fc, and other CLI tools
set -gx EDITOR micro
set -gx VISUAL micro

# Keep ripgrep and Atuin configs inside ~/.config instead of cluttering $HOME
set -gx RIPGREP_CONFIG_PATH "$HOME/.config/ripgrep/config"
set -gx ATUIN_CONFIG_DIR "$HOME/.config/atuin"

# Use GNOME Keyring's SSH agent socket (gcr-ssh-agent) when available
if set -q XDG_RUNTIME_DIR; and test -S "$XDG_RUNTIME_DIR/gcr/ssh"
    set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/gcr/ssh"
end
