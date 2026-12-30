# dotfiles

My personal macOS dotfiles, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Install
```sh
git clone https://github.com/matthew-collett/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh --vault ~/path-to-vault
```

## Additional configuration
These cannot be scripted or configured and must be manually set up

### Hyper key
Caps Lock is one of the most ergonomic but useless keys on a keyboard. It is often useful to remap this as an extra modifier to create shortcuts.

In [Raycast](https://manual.raycast.com/hyper-key), set `Settings > Keyboard > Hyper Key` to Caps Lock
> Quick Press to Trigger Escape maps a single tap to escape (very handy) and Include Shift off omits shift from the modifier (avoids macOS conflicts)

### Git
Set git identity in `~/.gitconfig.local`:
```ini
[user]
	name = Your Name
	email = you@example.com
```

## Notes
- Installation is idempotent
- All folders are a stow package. A package with an `install.sh` installs itself
- Install again after opening firefox since it creates your profile after first launch
- Some configs also load a `*.local` file for machine-specific settings
- Tools used strictly in nvim are managed by Mason, otherwise homebrew
- Themes for starship, tuios, and claude are generated from ghostty
