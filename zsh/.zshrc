# -----------------
# Environment
# -----------------
# Must be set before Zim modules are initialized, since some modules
# (zim-mise, exa, fzf, ...) look up commands in PATH at init time.
# Homebrew's `brew shellenv` is handled by the Zim homebrew module.

case "$OSTYPE" in
  darwin*)
    # Homebrew
    export HOMEBREW_AUTO_UPDATE_SECS=86400
    export HOMEBREW_NO_ENV_HINTS=1
    # GNU Coreutils
    export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
    # Bitwarden SSH Agent
    export SSH_AUTH_SOCK=$HOME/.bitwarden-ssh-agent.sock
    # XQuartz Display
    export DISPLAY=:0
    # Java
    export JAVA_HOME=/Library/Java/JavaVirtualMachines/liberica-jdk-25-full.jdk/Contents/Home
    export PATH=$PATH:$JAVA_HOME/bin
    # Ruby
    export PATH=$PATH:/opt/homebrew/lib/ruby/gems/4.0.0/bin
    ;;

  linux*)
    # Important PATH
    export PATH="$PATH:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
    # Nvim
    export PATH="$PATH:/opt/nvim-linux-arm64/bin"
    ;;
esac

# ~/.local/bin
export PATH=$PATH:$HOME/.local/bin
# Go
export GOPATH=$HOME/.go
export PATH=$PATH:$GOPATH/bin


# -----------------
# Zsh configuration
# -----------------

#
# History
#
HISTFILE=~/.zsh_hist
setopt HIST_IGNORE_ALL_DUPS

#
# Input/output
#
bindkey -e
WORDCHARS=${WORDCHARS//[\/]}

# --------------------
# Module configuration
# --------------------

#
# zsh-autosuggestions
#
# Disable automatic widget re-binding on each precmd. This can be set when
# zsh-users/zsh-autosuggestions is the last module in your ~/.zimrc.
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
# Customize the style that the suggestions are shown with.
# See https://github.com/zsh-users/zsh-autosuggestions/blob/master/README.md#suggestion-highlight-style
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

#
# zsh-syntax-highlighting
#
# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters.md
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)
# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md#how-to-tweak-it
#typeset -A ZSH_HIGHLIGHT_STYLES
#ZSH_HIGHLIGHT_STYLES[comment]='fg=242'

#
# Initialize modules
#
ZIM_HOME=${ZDOTDIR:-${HOME}}/.zim
# Download zimfw plugin manager if missing.
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  if (( ${+commands[curl]} )); then
    curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  else
    mkdir -p ${ZIM_HOME} && wget -nv -O ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  fi
fi
# Install missing modules, and update ${ZIM_HOME}/init.zsh if missing or outdated.
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi
# Initialize modules.
source ${ZIM_HOME}/init.zsh
# }}} End configuration added by Zim Framework install

# --------------------
# mise
# --------------------
if (( ${+commands[mise]} )); then
  eval "$(mise activate zsh)"
fi

# --------------------
# Aliases
# --------------------
