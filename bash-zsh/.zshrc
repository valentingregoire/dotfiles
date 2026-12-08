# DEV TOOLS
# allows for shit-enter
bindkey '^J' self-insert
bindkey -M viins '^J' self-insert
## neovim/nvim
# this config must happen after the pyenv config because of rewriting of the PATH somehow
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

## nvm node
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export NODE_EXTRA_CA_CERTS=/etc/pki/ca-trust/source/anchors/basf_root_authority_chain.pem

## Python pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# UV
UV_NATIVE_TLS=true
# export UV_INDEX_URL=https://nexus.roqs.basf.net/repository/python/simple

# ENV

## dotenv
set -a
source $HOME/.env
set +a

## certificates
# export REQUESTS_CA_BUNDLE=/etc/pki/ca-trust/source/anchors/basf_root_authority_chain.pem
# export CURL_CA_BUNDLE=/etc/pki/ca-trust/source/anchors/basf_root_authority_chain.pem

# disable unicode code point (ctrl-shift-u)
export GTK_IM_MODULE=ibus

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ZSH zap
export ZSH_THEME="powerlevel10k/powerlevel10k"
export ZSH="/home/valentin/.oh-my-zsh"

[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zap-zsh/supercharge"
plug "zap-zsh/zap-prompt"
plug "zsh-users/zsh-syntax-highlighting"
plug "romkatv/powerlevel10k"
plug "matthiasha/zsh-uv-env"

plugins=(
  git
  # gitfast
  gh
  pyenv
  nvm
  vi-mode
)

# Load and initialize completion system
autoload -Uz compinit
compinit

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# oh my zsh
source $ZSH/oh-my-zsh.sh


# Load Angular CLI autocompletion.
source <(ng completion script)
