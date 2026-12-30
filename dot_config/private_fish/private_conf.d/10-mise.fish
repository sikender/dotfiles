# ==============================================================================
# Mise Activation (loaded before 20-tools.fish and 30-shortcuts.fish)
# Location: ~/.config/fish/conf.d/10-mise.fish
#
# Because starship, atuin, zoxide, fzf, eza, fd, ripgrep, bat, delta, tlrc, and
# gh are installed via mise, mise must populate PATH first:
# - Interactive shells get full hook-based activation (fast, directory-aware).
# - Non-interactive shells/scripts get lightweight shims.
# ==============================================================================

if command -q mise
    if status is-interactive
        mise activate fish | source
    else
        mise activate fish --shims | source
    end
end
