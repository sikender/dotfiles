# Helper for the `!!` abbreviation in conf.d/30-shortcuts.fish.
# Expands to the most recent command in Fish's history.
function __fish_last_history_item
    test -n "$history[1]"; and printf '%s\n' $history[1]
end
