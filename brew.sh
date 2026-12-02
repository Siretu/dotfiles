#!/usr/bin/env bash
# Install or upgrade the command-line tools and apps listed in Brewfile.

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

brew update
brew bundle --file=Brewfile
git lfs install

# macOS has no `sha256sum`; point it at the GNU one from coreutils.
if ! command -v sha256sum &> /dev/null; then
	ln -s "$(brew --prefix)/bin/gsha256sum" "$(brew --prefix)/bin/sha256sum"
fi

brew cleanup
