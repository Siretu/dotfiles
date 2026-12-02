# Homebrew (Apple Silicon or Intel)
if [ -x /opt/homebrew/bin/brew ]; then
	eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
	eval "$(/usr/local/bin/brew shellenv)"
fi

# Tools installed per user (pipx, Claude Code)
export PATH="$HOME/.local/bin:$PATH"

# Machine-specific settings that aren't committed
[ -r ~/.zprofile.local ] && source ~/.zprofile.local
