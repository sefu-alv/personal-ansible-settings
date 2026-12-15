# Change to preferred alias or delete
alias d 'nvim'

if status is-interactive
	command -q atuin; and atuin init fish | source
end
