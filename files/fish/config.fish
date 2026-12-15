# Deployed by ansible (~/ansible/shell-setup). Based on the CachyOS host config,
# minus the CachyOS-only source line and desktop flatpak aliases.

alias d 'nvim'

if status is-interactive
    # fzf: Ctrl-T insert file, Alt-C cd into dir (Ctrl-R is taken over by atuin below)
    if command -q fzf
        if fzf --fish >/dev/null 2>&1          # fzf >= 0.48
            fzf --fish | source
        else if test -f /usr/share/doc/fzf/examples/key-bindings.fish   # older Debian/Ubuntu fzf
            source /usr/share/doc/fzf/examples/key-bindings.fish
            fzf_key_bindings
        end
    end

    # atuin last so it owns Ctrl-R and the up arrow
    command -q atuin; and atuin init fish | source
end

command -q pyenv; and pyenv init - fish | source
