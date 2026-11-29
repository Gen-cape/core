# Disable welcome greeting
set -g fish_greeting

set -gx EDITOR nvim

set -g fish_color_normal normal
set -g fish_color_command cyan
set -g fish_color_param blue
set -g fish_color_option blue
set -g fish_color_quote green
set -g fish_color_redirection magenta
set -g fish_color_end white
set -g fish_color_error red
set -g fish_color_autosuggestion brblack

zoxide init fish | source

# Hook Starship prompt
if type -q starship
    starship init fish | source
end

# Hook FZF (Ctrl+T for files, Alt+C for directory jump)
if status is-interactive; and type -q fzf
    fzf --fish | source
end

# Variables
set -l flakeDir ~/core

# Navigation & edit abbreviations
abbr -a .. 'cd ..'
abbr -a ... 'cd ../../'
abbr -a .... 'cd ../../../'

abbr -a v 'nvim'
abbr -a 'v.' 'nvim .'
abbr -a vc 'nvim ~/core/'

# Tools
abbr -a ya 'yazi'
abbr -a ls 'eza'
abbr -a jl 'jj log -r :: --no-pager --limit 20'
abbr -a jk 'jj-fzf'
abbr -a cd 'z'
abbr -a j 'just'
abbr -a g 'just -g'

# NixOS / Flake management
abbr -a switch "nh os switch $flakeDir"
abbr -a boot-switch "nh os boot $flakeDir && reboot"
abbr -a upd "nix flake update --flake $flakeDir"
