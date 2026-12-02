#!/usr/bin/env bash
# Copy the dotfiles into your home folder. Run again after changing them.
#
# Usage: ./bootstrap.sh [--force]
#   --force  don't ask before overwriting files

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

git pull --ff-only origin main || echo "Couldn't pull the latest dotfiles; using the local copy."

function doIt() {
	# ~/.gitconfig gets replaced below. Keep this machine's identity by moving
	# it to ~/.gitconfig.local, which the new ~/.gitconfig includes.
	local key value
	for key in user.name user.email user.signingkey; do
		value=$(git config --file ~/.gitconfig "$key" 2> /dev/null) || continue
		git config --file ~/.gitconfig.local "$key" &> /dev/null \
			|| git config --file ~/.gitconfig.local "$key" "$value"
	done

	rsync --exclude ".git/" \
		--exclude ".DS_Store" \
		--exclude "install.sh" \
		--exclude "bootstrap.sh" \
		--exclude "brew.sh" \
		--exclude "Brewfile" \
		--exclude "macos.sh" \
		--exclude "init/" \
		--exclude "schemes/" \
		--exclude "README.md" \
		--exclude "LICENSE-MIT.txt" \
		-avh --no-perms . ~;
	echo "Done. Open a new terminal window to load the changes."
}

if [ "$1" == "--force" -o "$1" == "-f" ]; then
	doIt;
else
	read -p "This may overwrite existing files in your home directory. Are you sure? (y/N) " -n 1;
	echo "";
	if [[ $REPLY =~ ^[Yy]$ ]]; then
		doIt;
	else
		echo "Skipped copying the dotfiles. Run ./bootstrap.sh to copy them.";
	fi;
fi;
unset doIt;
