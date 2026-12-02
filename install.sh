#!/usr/bin/env bash
# Set up a Mac from these dotfiles. Safe to run again.
#
# Usage: ./install.sh [--macos] [--yes]
#   --macos  also apply the macOS settings in macos.sh (asks for your password)
#   --yes    don't ask before overwriting files in your home folder

set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

APPLY_MACOS=0
BOOTSTRAP_ARGS=()
for arg in "$@"; do
	case "$arg" in
		--macos) APPLY_MACOS=1 ;;
		--yes|-y|--force|-f) BOOTSTRAP_ARGS=(--force) ;;
		*) echo "Unknown option: $arg" >&2; exit 1 ;;
	esac
done

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }

# Put Homebrew on PATH (Apple Silicon or Intel), if it's installed.
load_brew() {
	local brew
	for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
		if [ -x "$brew" ]; then
			eval "$("$brew" shellenv)"
			return 0
		fi
	done
	return 1
}

step "Xcode Command Line Tools"
if ! xcode-select -p &> /dev/null; then
	xcode-select --install || true
	echo "Finish the installer that just opened, then run ./install.sh again."
	exit 1
fi

step "Homebrew"
if ! load_brew; then
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
	load_brew
fi

step "Oh My Zsh"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
	# Don't start a new shell, change the login shell or replace ~/.zshrc;
	# this script handles those.
	RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
		sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [ "$(dscl . -read "$HOME" UserShell | awk '{print $2}')" != "/bin/zsh" ]; then
	step "Changing your login shell to zsh"
	chsh -s /bin/zsh
fi

step "Dotfiles"
./bootstrap.sh ${BOOTSTRAP_ARGS[@]+"${BOOTSTRAP_ARGS[@]}"}

step "Git identity"
if git config --file ~/.gitconfig.local user.email &> /dev/null; then
	echo "Using $(git config --file ~/.gitconfig.local user.name) <$(git config --file ~/.gitconfig.local user.email)> from ~/.gitconfig.local"
elif [ -t 0 ]; then
	read -rp "Name for git commits: " git_name
	read -rp "Email for git commits: " git_email
	git config --file ~/.gitconfig.local user.name "$git_name"
	git config --file ~/.gitconfig.local user.email "$git_email"
else
	echo "No git identity set. Add user.name and user.email to ~/.gitconfig.local."
fi

step "Homebrew packages"
./brew.sh

if [ "$APPLY_MACOS" = 1 ]; then
	step "macOS settings"
	./macos.sh
fi

step "Done"
echo "Open a new terminal window (or run: exec zsh -l) to load the new setup."
[ "$APPLY_MACOS" = 1 ] || echo "To also apply the macOS settings, run: ./macos.sh"
