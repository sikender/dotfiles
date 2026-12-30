# Directory tree view via `eza`, respecting .gitignore.
# Usage:
#   lt              # tree of current dir, depth 2
#   lt 3            # tree of current dir, depth 3
#   lt 3 src/       # tree of src/, depth 3
function lt --description "Directory tree via eza (optional first arg = depth, default 2)"
    if not command -q eza
        echo "lt: eza is not installed" >&2
        return 1
    end

    set -l depth 2
    set -l rest $argv
    if test (count $argv) -ge 1; and string match -qr '^[0-9]+$' -- "$argv[1]"
        set depth $argv[1]
        set rest $argv[2..-1]
    end

    eza --tree --level="$depth" --icons=auto --git-ignore $rest
end
