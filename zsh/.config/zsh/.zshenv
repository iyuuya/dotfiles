unsetopt GLOBAL_RCS
export ZDOTDIR="$HOME/.config/zsh"

export EDITOR=nvim
export LANG=en_US.UTF-8
export MOCWORD_DATA=$HOME/.local/share/mocword/mocword.sqlite

typeset -U path PATH
typeset -U fpath FPATH
path=(
  $HOME/.local/bin(N-/)
  $HOME/.local/share/bob/nvim-bin(N-/)
  $HOME/.local/share/mise/shims(N-/)
  $HOME/go/bin(N-/)
  /opt/homebrew/bin(N-/)
  /opt/homebrew/sbin(N-/)
  /usr/local/bin(N-/)
  /usr/bin(N-/)
  /bin(N-/)
  /usr/local/sbin(N-/)
  /usr/sbin(N-/)
  /sbin(N-/)
  $path
)

if [ -d /home/linuxbrew/.linuxbrew/bin ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

  if ! command -v mise > /dev/null 2>&1 && command -v asdf > /dev/null 2>&1; then
    . $(brew --prefix asdf)/libexec/asdf.sh
  fi
else
  if ! command -v mise > /dev/null 2>&1 && test -f $HOME/.asdf/asdf.sh; then
    . $HOME/.asdf/asdf.sh
  fi
fi

# if test -f $HOME/.tok2/profile; then
#   source "$HOME/.tok2/profile"
# fi

if test -f /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.zsh.inc; then
  source /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.zsh.inc
fi
if test -f /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/path.zsh.inc; then
  source /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/path.zsh.inc
fi

if [ -e "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

if test -f $HOME/.config/zsh/.zshenv.local; then
  source "$HOME/.config/zsh/.zshenv.local"
fi

export DISABLE_TELEMETRY=1
export DISABLE_ERROR_REPORTING=1

_ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/init"

_zsh_cache_is_today() {
  local file=$1
  [[ -s "$file" ]] || return 1
  zmodload -F zsh/stat b:zstat 2>/dev/null
  zmodload zsh/datetime 2>/dev/null
  local today
  local -a fdate
  strftime -s today '%Y-%m-%d' $EPOCHSECONDS
  zstat -F '%Y-%m-%d' -A fdate +mtime "$file" 2>/dev/null || return 1
  [[ "${fdate[1]}" == "$today" ]]
}

_zsh_cached_source() {
  local name=$1 bin=$2
  shift 2

  local cache_file="${_ZSH_CACHE_DIR}/${name}.zsh"
  local bin_path
  if [[ "$bin" == /* ]]; then
    bin_path=$bin
  else
    bin_path=${commands[$bin]:-}
  fi

  if ! _zsh_cache_is_today "$cache_file" || [[ -n "$bin_path" && "$bin_path" -nt "$cache_file" ]]; then
    mkdir -p "$_ZSH_CACHE_DIR"
    local tmp_file="${cache_file}.tmp.$$"
    if "$@" >| "$tmp_file" && [[ -s "$tmp_file" ]]; then
      mv -f "$tmp_file" "$cache_file"
    else
      rm -f "$tmp_file"
      eval "$("$@")"
      return $?
    fi
  fi

  source "$cache_file"
}
