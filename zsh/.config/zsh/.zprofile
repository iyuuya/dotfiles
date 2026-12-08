if [ -f /opt/homebrew/bin/brew ]; then
  _zsh_cached_source "brew-shellenv" /opt/homebrew/bin/brew /opt/homebrew/bin/brew shellenv zsh
fi

# brew shellenv が /opt/homebrew/{bin,sbin} を先頭に追加するので、ユーザーのパスを再度先頭へ
path=(
  $HOME/.local/bin(N-/)
  $HOME/.local/share/bob/nvim-bin(N-/)
  $HOME/.local/share/mise/shims(N-/)
  $HOME/go/bin(N-/)
  $path
)

if [ -e ~/.orbstack/shell/init.zsh ]; then
  source ~/.orbstack/shell/init.zsh 2>/dev/null || :
fi
