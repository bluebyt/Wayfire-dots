set fish_greeting
fastfetch

export LS_COLORS="*.ini=31:*.ttf=36:*.toml=35"

set -x PATH $PATH ~/.bin
set -x PATH $PATH ~/.local/bin
set -x PATH $PATH ~/.local/bin/eww
set -x PATH $PATH ~/.local/bin/go/bin/
set -x PATH $PATH ~/.cargo/bin
set -U fish_user_paths /opt/wayfire/bin $fish_user_paths

set -x STARSHIP_CONFIG ~/.config/starship/tokyonight.toml
starship init fish | source

alias c='clear'
alias icat='kitten icat'
alias ranger='ranger ~/Pictures'
alias ls='eza --group-directories-first --icons -a'
alias ll='eza --icons -l'
alias tree='eza --icons -T'
alias work='$HOME/.bin/cleanup_after_start.sh'
alias update='sudo pacman -Syu'
alias pipe='$HOME/Active/color-scripts/color-scripts/./pipes2'
alias unlock='sudo rm /var/lib/pacman/db.lck'    # remove pacman lock
alias play='ncmpcpp'
alias la='exa -a --color=always --group-directories-first'  # all files and dirs
alias unlock='sudo rm /var/lib/pacman/db.lck'    # remove pacman lock
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'  # remove orphaned packages
alias clean='sudo pacman -Sc' #removing old packages from cache
alias mpd='systemctl --user start mpDris2.service'
alias lite='SDL_VIDEODRIVER=wayland lite-xl ~/.config/wayfire.ini ~/.Wayfirehow.md & disown'
alias rio='~/.local/bin/rio -e ncmpcpp &'
alias picture='ristretto -s /mnt/media/Deviant/Art6/evening_in_dystopia.jpg &'
alias rule='pkill -f "rule_ipc.py"; sleep 0.2; python3 ~/.config/ipc-scripts/rule_ipc.py'
alias luciole_start='pkill -x luciole; ~/.config/ipc-scripts/luciole.py &'
alias ironbar='killall ironbar && ~/.config/scripts/start_way_ironbar.sh &'

fzf --fish | source

