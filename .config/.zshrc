# Private, per-machine settings (not in the repo)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

alias air='/Users/ayushchugh/go/bin/air'

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi
#
alias python=python3
alias fuck='fuck -y'

# dragonsay
# fortune -s computers | cowsay -f dragon | lolcat
# pokemonsay
# fortune | pokemonsay


# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# export PROMPT="%n@%m %~ %# "
source $ZSH/lib/git.zsh
# ZSH_THEME_GIT_PROMPT_PREFIX="("
# ZSH_THEME_GIT_PROMPT_SUFFIX=")"
# ZSH_THEME_GIT_PROMPT_DIRTY=" *"
# ZSH_THEME_GIT_PROMPT_CLEAN=""
# export PROMPT="%~ %# "

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="powerlevel10k/powerlevel10k"
ZSH_THEME=""
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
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
[ -f $HOMEBREW_PREFIX/etc/profile.d/autojump.sh ] && . $HOMEBREW_PREFIX/etc/profile.d/autojump.sh

plugins=(git stripe nx-completion docker npm yarn node autojump zsh-autosuggestions fast-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# export NVM_DIR="$HOME/.nvm"
# [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
# [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \.
# "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

export GPG_TTY=$(tty)
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# bun completions
[ -s "/Users/ayushchugh/.bun/_bun" ] && source "/Users/ayushchugh/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Node versions come from mise (it reuses the ones nvm downloaded, so keep ~/.nvm)
export NVM_DIR="$HOME/.nvm"
(( $+commands[mise] )) && eval "$(mise activate zsh)"
# nvm still works, but only loads if you call it
nvm() { unfunction nvm; source /opt/homebrew/opt/nvm/nvm.sh; nvm "$@"; }

# ---- Terminal look and tools ----
export EDITOR=nvim
export BAT_THEME="Catppuccin Mocha"

# Prompt (config: ~/.config/starship.toml)
(( $+commands[starship] )) && eval "$(starship init zsh)"

# z <name> jumps to a folder, zi picks one from a list
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

# Ctrl+T files, Alt+C folders
if (( $+commands[fzf] )); then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
  export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
  export FZF_DEFAULT_OPTS="--height=50% --layout=reverse --border=rounded \
    --color=fg:#cdd6f4,hl:#f38ba8,fg+:#cdd6f4,bg+:#3f3f3f,hl+:#f38ba8 \
    --color=border:#6c7086,header:#f38ba8,info:#cba6f7,prompt:#cba6f7 \
    --color=pointer:#f5e0dc,marker:#a6e3a1,spinner:#f5e0dc"
  [[ -t 0 ]] && source <(fzf --zsh)
fi

# Ctrl+R searches history with atuin (the up arrow stays as it was)
[[ -t 0 ]] && (( $+commands[atuin] )) && eval "$(atuin init zsh --disable-up-arrow)"

# Ctrl+F picks a project and opens its tmux session
bindkey -s '^F' '^Utmux-sessionizer\n'

# Only in a real terminal, so scripts and Claude Code still get plain ls and cat
if [[ -t 1 ]]; then
  alias ls='eza --icons=auto --group-directories-first'
  alias l='eza -la --icons=auto --group-directories-first --git'
  alias ll='eza -l --icons=auto --group-directories-first --git'
  alias la='eza -la --icons=auto --group-directories-first --git'
  alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
  alias cat='bat --paging=never'
fi
# lazygit and lazydocker look in ~/Library on macOS; point them at the configs here
export LG_CONFIG_FILE="$HOME/.config/lazygit/config.yml"
alias lg=lazygit
alias lzd='CONFIG_DIR="$HOME/.config/lazydocker" lazydocker'

# yz: browse files with yazi, and stay in the folder you end up in
yz() {
  local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
  yazi "$@" --cwd-file="$tmp"
  cwd="$(command cat -- "$tmp")"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
# ---- end terminal look and tools ----

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
export PATH="/opt/homebrew/opt/postgresql@17/bin:$PATH"

# Added by Antigravity
export PATH="/Users/ayushchugh/.antigravity/antigravity/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk@17"
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export LDFLAGS="-L/opt/homebrew/opt/postgresql@18/lib"
export CPPFLAGS="-I/opt/homebrew/opt/postgresql@18/include"
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

# Added by Antigravity
export PATH="/Users/ayushchugh/.antigravity/antigravity/bin:$PATH"
export AWS_PROFILE=terraform

# remove aliases by running `pmg setup remove` or deleting the line 
[ -f '/Users/ayushchugh/.pmg.rc' ] && source '/Users/ayushchugh/.pmg.rc'  # PMG source aliases

# remove PMG shims by running `pmg setup remove` or deleting the line
export PATH="/Users/ayushchugh/.pmg/bin:$PATH"  # PMG shims

# mise puts its own npm/npx first in PATH, so keep the PMG shims ahead of it
_pmg_first() { path=("$HOME/.pmg/bin" ${path:#$HOME/.pmg/bin}) }
autoload -Uz add-zsh-hook
add-zsh-hook precmd _pmg_first
add-zsh-hook chpwd _pmg_first
