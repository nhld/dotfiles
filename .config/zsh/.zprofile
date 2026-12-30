# Runs after macOS reorders PATH in /etc/zprofile, so PATH entries belong here.
typeset -U path

for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  if [[ -x "$brew" ]]; then
    eval "$("$brew" shellenv)"
    break
  fi
done
unset brew

path=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/go/bin" $path)
