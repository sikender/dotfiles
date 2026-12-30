# Regenerate Fish completions for mise-managed CLI tools (and optionally man pages).
# Usage:
#   update-completions           # Fast refresh for mise tools (called by mise postinstall hook)
#   update-completions --refresh # Also re-fetch eza.fish from upstream
#   update-completions --man     # Also run `fish_update_completions` for system man pages
function update-completions --description "Regenerate Fish completions for mise & system tools"
    argparse refresh man -- $argv
    or return 1

    set -l dir "$HOME/.config/fish/completions"
    mkdir -p "$dir"

    # Tools with built-in Fish completion generators
    command -q mise;     and mise completion fish                 > "$dir/mise.fish"
    command -q gh;       and gh completion -s fish                > "$dir/gh.fish"
    command -q atuin;    and atuin gen-completions --shell fish   > "$dir/atuin.fish"
    command -q bat;      and bat --completion fish                > "$dir/bat.fish"
    command -q delta;    and delta --generate-completion fish     > "$dir/delta.fish"
    command -q fd;       and fd --gen-completions fish            > "$dir/fd.fish"
    command -q rg;       and rg --generate complete-fish          > "$dir/rg.fish"
    command -q starship; and starship completions fish            > "$dir/starship.fish"
    command -q chezmoi;  and chezmoi completion fish              > "$dir/chezmoi.fish"

    # Tools that ship .fish completions inside their mise install directory
    set -l mise_installs "$HOME/.local/share/mise/installs"
    if test -f "$mise_installs/tlrc/latest/completions/tldr.fish"
        ln -sf "$mise_installs/tlrc/latest/completions/tldr.fish" "$dir/tldr.fish"
    end
    if test -f "$mise_installs/zoxide/latest/completions/zoxide.fish"
        ln -sf "$mise_installs/zoxide/latest/completions/zoxide.fish" "$dir/zoxide.fish"
    end

    # eza doesn't bundle eza.fish in its release tarball (also powers ls/ll/la aliases)
    if command -q eza; and command -q curl
        if set -q _flag_refresh; or not test -s "$dir/eza.fish"
            set -l tmp "$dir/eza.fish.tmp"
            if curl -fsSL https://raw.githubusercontent.com/eza-community/eza/main/completions/fish/eza.fish -o "$tmp" 2>/dev/null
                mv -f "$tmp" "$dir/eza.fish"
            else
                rm -f "$tmp"
            end
        end
    end

    # Optional: parse installed system man pages (micro, gio, ip, curl, tmux, etc.)
    if set -q _flag_man
        fish_update_completions
    end
end
