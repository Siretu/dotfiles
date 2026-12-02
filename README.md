# dotfiles

macOS setup: zsh with Oh My Zsh, git and shell config, Homebrew packages and
macOS settings. Based on [Mathias Bynens’ dotfiles](https://github.com/mathiasbynens/dotfiles).

## New Mac

```bash
git clone git@github.com:Siretu/dotfiles.git ~/work/dotfiles
cd ~/work/dotfiles
./install.sh            # add --macos to also apply macos.sh, --yes to skip the prompt
```

`install.sh` can be run again at any time. It installs the Xcode Command Line
Tools, Homebrew and Oh My Zsh if they're missing, copies the dotfiles into
`~` (`bootstrap.sh`), asks for a git name and email if none is set, and
installs everything in `Brewfile` (`brew.sh`).

On a Mac without GitHub access yet, clone with
`https://github.com/Siretu/dotfiles.git` instead.

## Day to day

- `./bootstrap.sh` copies changed dotfiles into `~`. It overwrites the copies
  in `~`, so make changes here, not there.
- `./brew.sh` installs or upgrades what's in `Brewfile`. Add packages there.
- `./macos.sh` applies the macOS settings. Log out and back in afterwards.
  Run it again after opening iTerm for the first time to apply the iTerm
  profile settings.

## Settings for one machine only

These files are never overwritten and aren't in the repo:

| File | Use it for |
|---|---|
| `~/.gitconfig.local` | `user.name`, `user.email` and other git settings |
| `~/.zprofile.local` | PATH and environment variables |
| `~/.config/.path`, `~/.config/.extra` | extra PATH entries, aliases and functions (loaded by `.zshrc`) |

## Thanks to (from the original repo)…

* @ptb and [his _macOS Setup_ repository](https://github.com/ptb/mac-setup)
* [Ben Alman](http://benalman.com/) and his [dotfiles repository](https://github.com/cowboy/dotfiles)
* [Cătălin Mariș](https://github.com/alrra) and his [dotfiles repository](https://github.com/alrra/dotfiles)
* [Gianni Chiappetta](https://butt.zone/) for sharing his [amazing collection of dotfiles](https://github.com/gf3/dotfiles)
* [Jan Moesen](http://jan.moesen.nu/) and his [ancient `.bash_profile`](https://gist.github.com/1156154) + [shiny _tilde_ repository](https://github.com/janmoesen/tilde)
* Lauri ‘Lri’ Ranta for sharing [loads of hidden preferences](https://web.archive.org/web/20161104144204/http://osxnotes.net/defaults.html)
* [Matijs Brinkhuis](https://matijs.brinkhu.is/) and his [dotfiles repository](https://github.com/matijs/dotfiles)
* [Nicolas Gallagher](http://nicolasgallagher.com/) and his [dotfiles repository](https://github.com/necolas/dotfiles)
* [Sindre Sorhus](https://sindresorhus.com/)
* [Tom Ryder](https://sanctum.geek.nz/) and his [dotfiles repository](https://sanctum.geek.nz/cgit/dotfiles.git/about)
* [Kevin Suttle](http://kevinsuttle.com/) and his [dotfiles repository](https://github.com/kevinSuttle/dotfiles) and [macOS-Defaults project](https://github.com/kevinSuttle/macOS-Defaults), which aims to provide better documentation for [`~/.macos`](https://mths.be/macos)
* [Haralan Dobrev](https://hkdobrev.com/)
* Anyone who [contributed a patch](https://github.com/mathiasbynens/dotfiles/contributors) or [made a helpful suggestion](https://github.com/mathiasbynens/dotfiles/issues)
