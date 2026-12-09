# --- PATH ---
# export PATH=$GOPATH/bin:/usr/local/go/bin:$PATH

# --- Variáveis básicas ---
export EDITOR="${EDITOR:-nano}"

# --- Aliases ---
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias grep='grep --color=auto'
alias ec='$EDITOR "$HOME/.zshrc"'
alias sc='source "$HOME/.zshrc"'

# --- Histórico ---
setopt histignorealldups sharehistory
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history

# --- Configurações necessárias para temas do Oh My Zsh ---
setopt prompt_subst
autoload -Uz colors && colors

# --- Prompt nativo (mantido comentado para não conflitar com o zplug) ---
# autoload -Uz promptinit
# promptinit
# prompt bart

# Evita erro nos temas do Oh My Zsh que verificam repositórios SVN
# svn_prompt_info() {}

# --- zplug ---
source /usr/share/zplug/init.zsh

# Bibliotecas base do Oh My Zsh (evita erros de git_prompt_info e cores nos temas)
zplug "lib/async_prompt", from:oh-my-zsh
zplug "lib/git", from:oh-my-zsh
zplug "lib/theme-and-appearance", from:oh-my-zsh

# Plugins
zplug "zsh-users/zsh-autosuggestions"
zplug "zsh-users/zsh-completions"
# defer:2 garante que o syntax-highlighting carregue por último
zplug "zsh-users/zsh-syntax-highlighting", defer:2

# Tema (ative apenas UM por vez)
#zplug "themes/candy", from:oh-my-zsh, as:theme
#zplug "themes/ys", from:oh-my-zsh, as:theme

SPACESHIP_PROMPT_ORDER=(
  user          # Username section
  host          # Hostname section
  dir           # Current directory section
  git           # Git section (git_branch + git_status)
  node          # Node.js section
  ruby          # Ruby section
  xcode         # Xcode section
  swift         # Swift section
  golang        # Go section
  docker        # Docker section
  python
  conda
  venv          # virtualenv section
  pyenv         # Pyenv section
  time          # Time stampts section
  line_sep      # Line break
  # vi_mode       # Vi-mode indicator
  char          # Prompt character
)
SPACESHIP_DIR_TRUNC=3
SPACESHIP_DIR_TRUNC_REPO=false
SPACESHIP_USER_SUFFIX="@"
SPACESHIP_HOST_PREFIX=""
SPACESHIP_USER_SHOW=always
SPACESHIP_HOST_SHOW=always
SPACESHIP_TIME_SHOW=true
zplug "spaceship-prompt/spaceship-prompt", use:spaceship.zsh, from:github, as:theme

# Instala plugins ausentes automaticamente
if ! zplug check --verbose; then
    printf "Install? [y/N]: "
    if read -q; then
        echo; zplug install
    fi
fi

# Carrega plugins e tema sem poluir a tela
zplug load

# Inicializa o sistema de autocompletar APÓS o zplug carregar o zsh-completions
autoload -Uz compinit
compinit
