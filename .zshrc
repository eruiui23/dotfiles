# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="bira"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"


# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-interactive-cd)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"


# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias lg='lazygit'
bindkey -e
export KEYTIMEOUT=1
# ------------------ functions -------------------------
# Custom functions for nala/apt replacement
# apt() {
#   command nala "$@"
# }
#
# sudo() {
#   if [ "$1" = "apt" ]; then
#     shift
#     command sudo nala "$@"
#   else
#     command sudo "$@"
#   fi
# }

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# Path setting
export LD_PRELOAD=/usr/lib/x86_64-linux-gnu/alsa-lib/libasound_module_pcm_pulse.so
# export editor='vim'
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="/home/yucandy16/.nvm/versions/node/v22.19.0/bin/npm:$PATH"
export PATH="/home/yucandy16/.nvm/versions/node/v22.19.0/bin/node:$PATH"
export PATH=$PATH:/home/yucandy16/.spicetify
export PATH="$HOME/scripts:$PATH"
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH=$PATH:/usr/local/go/bin
export EDITOR="nvim"
export SUDO_EDITOR="nvim"
export EDITOR="nvim"
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx

export NVM_DIR="$HOME/.nvm"

lazy_nvm() {
  unset -f node npm npx nvm
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
}

node() { lazy_nvm; node "$@"; }
npm() { lazy_nvm; npm "$@"; }
npx() { lazy_nvm; npx "$@"; }
nvm() { lazy_nvm; nvm "$@"; }

# HERDR STUFF
# if [[ -o interactive ]] && [[ -z "$HERDR_PANE_ID" ]] && [[ -z "$TMUX" ]] && command -v herdr >/dev/null 2>&1; then
#   parent_proc="$(ps -p $PPID -o comm=)"
#   if [[ "$parent_proc" != "nemo" && "$parent_proc" != "zed-editor" && "$parent_proc" != "zed" ]]; then
#     if herdr api snapshot >/dev/null 2>&1; then
#       herdr workspace focus 1 >/dev/null 2>&1
#     fi
#     herdr
#   fi
# fi

## TMUX STUFF

# In your ~/.bashrc / ~/.zshrc: INI YG WORK
# Don't auto-launch tmux if running inside Nemo's embedded terminal
if [ -z "$TMUX" ] && [[ "$(ps -p $PPID -o comm=)" != "nemo" ]]; then
    # Your tmux launch command here
    # tmux new-session -A -s main
    tmux attach -t 0 || tmux new-session -s 0 
fi


# # Automatically open or attach to tmux
# if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ -z "$TMUX" ]]; then
#     tmux attach -t 0 || tmux new-session -s 0 
# fi

# Automatically join session '0' as a grouped session without creating new windows/panes
# if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ -z "$TMUX" ]]; then
#     if tmux has-session -t 0 2>/dev/null; then
#         tmux new-session -t 0
#     else
#         tmux new-session -s 0
#     fi
# fi

# Automatically join session '0' and open a new independent window
# if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ -z "$TMUX" ]]; then
#     if tmux has-session -t 0 2>/dev/null; then
#         tmux new-session -t 0 \; new-window
#     else
#         tmux new-session -s 0
#     fi
# fi

# new session
# if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ -z "$TMUX" ]]; then
#     tmux
# fi

export __GL_SHADER_DISK_CACHE_SKIP_CLEANUP=1
export __GL_SHADER_DISK_CACHE_SIZE=10737418240

# opencode
export PATH=/home/yucandy16/.opencode/bin:$PATH

# pnpm
export PNPM_HOME="/home/yucandy16/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"



# bun completions
[ -s "/home/yucandy16/.bun/_bun" ] && source "/home/yucandy16/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/home/yucandy16/.local/bin:$PATH"

# Auto-restore herdr-resurrect programs when starting a fresh herdr server
# herdr() 
#   case "${1:-}" in
#     api|plugin|server|--help|-h|--version|-V)
#       command herdr "$@"
#       return $?
#       ;;
#   esac
#
#   if ! command herdr api snapshot >/dev/null 2>&1; then
#     ("$HOME/dotfiles/scripts/herdr-auto-restore.sh" &)
#   fi
#   command herdr "$@"
# }
