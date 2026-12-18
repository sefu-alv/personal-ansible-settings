
# File listings
if type -q eza
	alias ls='eza --icons=auto --group-directories-first -la'
	alias ll='eza -lh --icons=auto --group-directories-first --git'
	alias la='eza -lah --icons=auto --group-directories-first --git'
	alias lt='eza --tree --level=2 --icons=auto'
	alias l.="eza -a | grep -e '^\.'"
end


# File viewing
if type -q bat
	alias cat='bat --paging=never'
end

if type -q batcat
	alias cat='batcat --paging=never'
end


# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Colors
alias grep='grep --color=auto'
alias diff='diff --color=auto'

# Editor
alias d ='nvim'

# Git
alias ga='git add'
alias gc='git commit'
alias gcb='git checkout -b'
alias gb='git branch'
alias gs='git switch'
alias gm='git merge'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

