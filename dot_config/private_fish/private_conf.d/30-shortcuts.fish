# ==============================================================================
# Interactive Abbreviations & Transparent CLI Wrappers
# Location: ~/.config/fish/conf.d/30-shortcuts.fish
# ==============================================================================

if not status is-interactive
    return
end

# --- Abbreviations (expand inline so real commands are saved in history) ------
abbr -a c 'clear; printf "\e[3J"'
abbr -a reload 'exec fish'
abbr -a paths 'string join \n $PATH'
abbr -a dl 'curl -fLO'
abbr -a myip 'curl -fsS -4 ifconfig.co'
if command -q ip
    abbr -a localip 'ip -br -c addr'
end

# Safe delete via system Trash instead of permanent `rm`
if command -q gio
    abbr -a del 'gio trash'
else if command -q trash
    abbr -a del 'trash'
end

# Wayland clipboard shortcuts (requires `wl-clipboard`)
if command -q wl-copy
    abbr -a pbcopy 'wl-copy'
    abbr -a pbpaste 'wl-paste'
end

# Bash-style `!!` anywhere on the command line (e.g. `sudo !!`)
abbr -a !! --position anywhere --function __fish_last_history_item

# Wipe both screen and scrollback on Ctrl+L (overrides Fish's scrollback-push)
bind ctrl-l 'printf "\e[2J\e[3J\e[H"' clear-screen

# --- Transparent CLI Wrappers -------------------------------------------------
# Modern `ls` via eza (use `command ls` if you ever need GNU ls)
if command -q eza
    alias ls='eza --icons=auto --group-directories-first'
    alias ll='eza -la --icons=auto --git --time-style=relative --group-directories-first'
    alias la='eza -a --icons=auto --group-directories-first'
end

# Syntax-highlighted `cat` via bat (use `command cat` for raw output)
if command -q bat
    alias cat='bat --style=plain --paging=never'
    alias catp='bat'
end
