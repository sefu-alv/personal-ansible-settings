# Cheat sheet for the CLI tools I've installed.
# Usage:  tools          → list everything
#         tools <name>   → show examples for one tool (via tldr)
#
# To add a tool, add a line to `entries` below:
#   "binary|what it does|how to use it"
 
function tools --description 'Cheat sheet for my terminal tools'
    set -l entries \
        "z|zoxide: smarter cd that learns your folders|z <part of path>  ·  zi (pick interactively)  ·  z - (go back)" \
        "fzf|fuzzy finder for files, history, anything|Ctrl-T (insert file)  ·  Alt-C (cd into dir)  ·  nvim (fzf)" \
        "rg|ripgrep: fast search inside files|rg <pattern> [path]  ·  -i (ignore case)  ·  -t py (only .py)  ·  -l (filenames only)" \
        "tldr|short, example-first man pages|tldr <command>" \
        "atuin|searchable shell history, synced|Ctrl-R or ↑ (search history)  ·  atuin stats" \
        "lazygit|terminal UI for git|lazygit (inside a repo)  ·  ? (show keys)  ·  q (quit)"
 
    # `tools rg` → show examples for that tool
    if test (count $argv) -gt 0
        if command -q tldr
            tldr $argv[1]
        else
            man $argv[1]
        end
        return
    end
 
    set -l indent (string repeat -n 14 ' ')
 
    echo
    set_color --bold; echo "  My terminal tools"; set_color normal
    echo
 
    for entry in $entries
        set -l parts (string split '|' -- $entry)
 
        # ✓ if it's on PATH, ✗ if it's missing
        if command -q $parts[1]
            set_color green; echo -n "  ✓ "
        else
            set_color red; echo -n "  ✗ "
        end
 
        set_color --bold yellow; echo -n (string pad -r -w 10 $parts[1])
        set_color normal; echo $parts[2]
        set_color cyan; echo "$indent$parts[3]"
        set_color normal
        echo
    end
 
    set_color brblack
    echo "  tools <name>  for examples  ·  edit ~/.config/fish/functions/tools.fish to add more"
    set_color normal
    echo
end

