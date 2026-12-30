# ==============================================================================
# CLI Tool Defaults & Interactive Hooks
# Location: ~/.config/fish/conf.d/20-tools.fish
# ==============================================================================

# --- Environment Defaults (guarded so missing tools never break the shell) ----
# Use `bat` for syntax-highlighted man pages.
# MANROFFOPT="-c" fixes SGR escape-sequence rendering with modern groff.
if command -q bat
    set -gx MANROFFOPT "-c"
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
end

# Configure `fzf` with a clean UI, `fd` for file/dir discovery, and previews.
if command -q fzf
    set -gx FZF_DEFAULT_OPTS "--height=50% --layout=reverse --border=rounded --info=inline"

    if command -q fd
        # Respect .gitignore, include dotfiles, strip leading ./, skip .git/
        set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --strip-cwd-prefix --exclude .git'
        # Keep widget commands Fish-local (-g) and honor fzf's `$dir` prefix (including spaces)
        set -g FZF_CTRL_T_COMMAND 'begin; if test "$dir" = .; fd --type f --hidden --strip-cwd-prefix --exclude .git; else; fd --type f --hidden --exclude .git "" -- (string unescape -- $dir); end; end'
        set -g FZF_ALT_C_COMMAND 'begin; if test "$dir" = .; fd --type d --hidden --strip-cwd-prefix --exclude .git; else; fd --type d --hidden --exclude .git "" -- (string unescape -- $dir); end; end'
    end

    if command -q bat
        set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
    end

    if command -q eza
        set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --icons=auto --color=always {} | head -n 50'"
    end
end

# --- Interactive Shell Hooks --------------------------------------------------
if status is-interactive
    # Starship: prompt (config: ~/.config/starship.toml)
    if command -q starship
        starship init fish | source
    end

    # Zoxide: smart `cd` (use `builtin cd` to bypass)
    if command -q zoxide
        zoxide init fish --cmd cd | source
    end

    # fzf: Ctrl+T (files), Alt+C (directories); disable Ctrl+R when Atuin owns it
    if command -q fzf
        if command -q atuin
            set -g FZF_CTRL_R_COMMAND ""
        end
        fzf --fish | source
    end

    # Atuin: SQLite-backed history on Ctrl+R (config: ~/.config/atuin/config.toml).
    # `--disable-up-arrow` preserves Fish's native prefix search on Up-Arrow.
    if command -q atuin
        atuin init fish --disable-up-arrow | source
    end
end
