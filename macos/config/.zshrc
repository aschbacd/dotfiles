# ------------------------------
#   HOMEBREW
# ------------------------------

export PATH="/opt/homebrew/bin:$PATH"

# ------------------------------
#   OH MY ZSH
# ------------------------------

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

CASE_SENSITIVE="false"              # case auto-correction
HYPHEN_INSENSITIVE="true"           # hypen auto-correction
HIST_STAMPS="yyyy-mm-dd"            # command execution time stamp shown in the history command output

zstyle ':omz:update' mode auto      # update automatically without asking
zstyle ':omz:update' frequency 7    # auto-update every week

# PLUGINS
plugins=(direnv fzf git ssh-agent zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

# ------------------------------
#   ALIASES & FUNCTIONS
# ------------------------------

# ALIASES

alias ll='ls -lah'
alias pping='prettyping'
alias k='kubectl'
alias p='pulumi'

# FUNCTIONS

mkcd() {
  mkdir -p -- "$1" &&
  cd -P -- "$1"
}

set_up_git() {
    declare -A emails signingkeys

    emails[arivo]="d.aschbacher@arivo.co"
    signingkeys[arivo]="DAF4AEE12563A0EAE5043FD69FC25B037D04A5A9"

    git config --local user.email "${emails[$1]}"
    git config --local user.signingkey "${signingkeys[$1]}"
}

# ------------------------------
#   ENVIRONMENT VARIABLES
# ------------------------------

# CHARACTER SET
export LC_ALL=en_US.UTF-8

# GPG TTY (GIT)
export GPG_TTY=$(tty)

# ------------------------------
#   CORE UTILS
# ------------------------------

BREW_OPT="/opt/homebrew/opt"
export PATH="$BREW_OPT/coreutils/libexec/gnubin:$PATH"
export PATH="$BREW_OPT/findutils/libexec/gnubin:$PATH"
export PATH="$BREW_OPT/gnu-sed/libexec/gnubin:$PATH"
export PATH="$BREW_OPT/gnu-tar/libexec/gnubin:$PATH"
