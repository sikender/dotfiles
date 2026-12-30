# Create a directory (or clone a Git repo URL) and immediately `cd` into it.
# Usage:
#   take my-project
#   take https://github.com/user/repo
function take --description "Create directory (or git clone URL) and cd into it"
    if test (count $argv) -eq 0
        echo "Usage: take <dir | git-url>" >&2
        return 1
    end

    set -l target "$argv[1]"
    if string match -qr '^(https?://|git@|ssh://).*\.git$|^https://github\.com/[^/]+/[^/]+/?$' -- "$target"
        git clone "$target"; or return $status
        set -l repo_dir (string replace -r '/$' '' -- "$target" | path basename | string replace -r '\.git$' '')
        cd "$repo_dir"
    else
        mkdir -p "$target"; and cd "$target"
    end
end
