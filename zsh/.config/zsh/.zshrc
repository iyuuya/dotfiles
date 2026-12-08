export GPG_TTY=$TTY

if command -v bw >/dev/null 2>&1; then
  function envwarden_setup() {
    eval "export BW_SESSION=\"\$(bw unlock --raw)\"; export ENVWARDEN_FOLDERID=\$(bw get folder Dev/envwarden | jq -r .id)"
    if command -v envchain >/dev/null 2>&1; then
      alias envchain=envwarden
    fi
  }
fi

function ghq-cd() {
  repos=$(ghq list --full-path) &&
    repo=$(echo $repos | fzf +m) &&
  cd "$repo"
}

function ghq-update-all() {
  ghq get -u -p $(ghq list)
}

function gw-cd() {
worktrees=$(git worktree list) &&
  worktree=$(echo $worktrees | fzf +m) &&
  cd $(echo "$worktree" | awk '{print $1}')
}

function gw-rm() {
worktrees=$(git worktree list) &&
  worktree=$(echo $worktrees | fzf +m) &&
  git worktree remove $(echo "$worktree" | awk '{print $1}')
}

function gco() {
  b=$(git branch | rg -v '[+*]' | tr -d '[:blank:]' | fzf +m --preview='echo "## Log ==========" && git log HEAD...{} -n 3 --date-order --reverse && echo "\n## Diff ==========" && git diff HEAD...{}') &&
    git checkout $b
  }

function sw() {
  if [ "$#" -ne 1 ]; then
    echo "sw: USER"
    return 1
  fi

  local user=$1
  export P_USERNAME=$user

  if [ ! -e ~/.ssh/${user} ]; then
    echo "No ssh: ${user}"
  else
    ln -sf ~/.ssh/$user ~/.ssh/config
  fi

  if [ ! -e ~/.config/git/${user} ]; then
    echo "No git: ${user}"
  else
    ln -sf ~/.config/git/$user ~/.config/git/local
  fi

  if [ -e ~/.config/zsh/.zshenv.${user} ]; then
    echo "link zshenv"
    ln -sf ~/.config/zsh/.zshenv.$user ~/.config/zsh/.zshenv.local
    source ~/.config/zsh/.zshenv.local
  else
    rm ~/.config/zsh/.zshenv.local
  fi

  if [ -e ~/.config/zsh/.zshrc.${user} ]; then
    echo "link zshrc"
    ln -sf ~/.config/zsh/.zshrc.$user ~/.config/zsh/.zshrc.local
    source ~/.config/zsh/.zshrc.local
  else
    rm ~/.config/zsh/.zshrc.local
  fi
}

function enable-secret-mode() {
  PROMPT='%D %* $ '
  RPROMPT=
}

function disable-secret-mode() {
PROMPT='%F{green}%n%F{yellow}@%F{red}%M%f - %D %*
$ '
RPROMPT='[%~]'
}

function fzf-tmux-attach() {
list=$(tmux ls)
[ $? != 0 ] && return $?

if [ -z $TMUX ]; then
  if [ $# -eq 1 ]; then
    tmux attach -t $1
  else
    selected=$(echo $list | fzf | tr -d : | awk '{ print $1 }') && tmux attach -t $selected
  fi
else
  tmux choose-tree
fi
}

function zsh-cache-refresh() {
  rm -rf "$_ZSH_CACHE_DIR" "${ZDOTDIR}/.zcompdump" "${ZDOTDIR}"/.zcompdump.*(N)
  echo "Cleared zsh cache: $_ZSH_CACHE_DIR and ${ZDOTDIR}/.zcompdump"
  if [[ "${1:-}" != "--no-exec" ]]; then
    echo "Reloading zsh..."
    exec "${SHELL:-zsh}" -l
  fi
}

fpath=(
  ${ZDOTDIR}/functions
  "${fpath[@]}"
)

autoload -Uz lightmode

if command -v mise > /dev/null 2>&1; then
  if [ ! -f "$ZDOTDIR/functions/_mise" ]; then
    mise completion zsh > "$ZDOTDIR/functions/_mise"
  fi
elif command -v asdf > /dev/null 2>&1; then
  fpath=(${ASDF_DIR}/completions $fpath)
fi

() {
  local zcompdump="${ZDOTDIR}/.zcompdump"
  autoload -Uz compinit
  if _zsh_cache_is_today "$zcompdump"; then
    compinit -C -d "$zcompdump"
  else
    compinit -d "$zcompdump"
  fi
}

if command -v mise > /dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

if command -V direnv > /dev/null 2>&1; then
  _zsh_cached_source "direnv" direnv direnv hook zsh
fi

if command -v eza >/dev/null 2>&1; then
  alias ls=eza
elif command -v exa >/dev/null 2>&1; then
  alias ls=exa
fi
alias la="ls -a"
alias ll="ls -l"
alias dir="ls -la"

alias mux=tmuxinator
alias t=tmux
alias tls='tmux ls'
alias tat=fzf-tmux-attach

alias g=git
alias gs='git status'
alias ga='git add'
alias gcm='git commit -m'

if [ -f /usr/share/vim/vim91/macros/less.sh ]; then
  alias less='/usr/share/vim/vim91/macros/less.sh'
fi

if command -v code-insiders > /dev/null 2>&1; then
  alias code='code-insiders'
fi

alias -g G='| grep'
alias -g L='| less'
alias -g H='| head'
alias -g T='| tail'

if command -v zoxide > /dev/null 2>&1; then
  _zsh_cached_source "zoxide" zoxide zoxide init zsh
  alias zo='zoxide'
  zo-cd() {
    t=$(zoxide query -i) && cd "$t"
  }
fi

if command -v atuin > /dev/null 2>&1; then
  _zsh_cached_source "atuin" atuin atuin init zsh
fi

function p_username() {
  echo -n "$P_USERNAME"
}

setopt PROMPT_SUBST
PROMPT='%F{green}$(p_username)%F{yellow}%f - %D %*
$ '
RPROMPT='[%~]'

if command -V starship > /dev/null 2>&1; then
  _zsh_cached_source "starship" starship starship init zsh
fi

# if command -V brew > /dev/null 2>&1; then
#   [ -f $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# fi

if command -v carapace > /dev/null 2>&1; then 
  export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
  _zsh_cached_source "carapace" carapace carapace _carapace zsh
  _zsh_cached_source "carapace-chmod" carapace carapace chmod zsh
fi

if command -v envet > /dev/null 2>&1; then
  _zsh_cached_source "envet" envet envet completion zsh
fi

autoload -Uz fzf-gh-run-failures
[[ "$OSTYPE" == darwin* ]] && autoload -Uz forti-vpn

if test -e $HOME/.config/zsh/.zshrc.local; then
  source "$HOME/.config/zsh/.zshrc.local"
fi

# https://github.com/catppuccin/fzf/blob/main/themes/catppuccin-fzf-mocha.sh
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"

if command -v herdr > /dev/null 2>&1; then
  _zsh_cached_source "herdr" herdr herdr completion zsh
  alias hls='herdr session list'
  alias hat=fzf-herdr-attach

  function fzf-herdr-attach() {
    list=$(herdr session list)
    selected=$(echo $list | fzf --header-lines=1 --layout=reverse | awk '{ print $1 }') && herdr session attach $selected
  }
fi

if command -v tkmd > /dev/null 2>&1; then
  _zsh_cached_source "tkmd" tkmd tkmd completions zsh
fi
