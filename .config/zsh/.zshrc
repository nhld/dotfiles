
# Avoid duplicates in zsh history
setopt HIST_IGNORE_ALL_DUPS # Ignore all duplicates (not just consecutive)
setopt HIST_SAVE_NO_DUPS    # Don't save duplicates to history file
HISTFILESIZE=1000000000

export NOTES_DIR="$HOME/Documents/obsidian-vaults-local/notes"

eval "$(zoxide init zsh)"
source <(fzf --zsh)
eval "$(starship init zsh)"
eval "$(fnm env --use-on-cd)"

source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
# Commands from `gem install`, newest Ruby first
path=(
  "$XDG_DATA_HOME"/gem/ruby/*/bin(NnOn)
  "$HOME"/.gem/ruby/*/bin(NnOn)
  /opt/homebrew/lib/ruby/gems/*/bin(NnOn)
  $path
)
export LDFLAGS="-L/opt/homebrew/opt/ruby/lib"
export CPPFLAGS="-I/opt/homebrew/opt/ruby/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/ruby/lib/pkgconfig"

# After zoxide, because aliases.zsh only maps cd to z once z exists
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/functions.zsh"

# Machine-local settings and tokens, not tracked by git
[[ -f "$ZDOTDIR/.zshrc.local" ]] && source "$ZDOTDIR/.zshrc.local"
