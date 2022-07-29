[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]]

# A1. Installation

## Arch Linux (AUR)<sup><a id="AUR" href="#user-content-AUR">†</a></sup>

### blesh-git (devel)

- [AUR (en) - blesh-git](https://aur.archlinux.org/packages/blesh-git)

```bash
# With makepkg
git clone https://aur.archlinux.org/blesh-git.git
cd blesh-git
makepkg -fsi

# With yay
yay -S blesh-git

# With paru
paru -S blesh-git

# With pacaur
pacaur -S blesh-git

# With pikaur
pikaur -S blesh-git

# With pakku
pakku -S blesh-git

# With yaourt
yaourt -S blesh-git

# With aurman
aurman -S blesh-git

# With trizen
trizen -S blesh-git

# With aura
sudo aura -Ax blesh-git
```

### blesh (stable)

- [AUR (en) - blesh](https://aur.archlinux.org/packages/blesh)

```bash
# With makepkg
git clone https://aur.archlinux.org/blesh.git
cd blesh
makepkg -fsi

# With yay
yay -S blesh

# With paru
paru -S blesh

# With pacaur
pacaur -S blesh

# With pikaur
pikaur -S blesh

# With pakku
pakku -S blesh

# With yaourt
yaourt -S blesh

# With aurman
aurman -S blesh

# With trizen
trizen -S blesh

# With aura
sudo aura -A blesh
```

## NixOS (nixpkgs)<sup><a id="nixpkgs" href="#user-content-nixpkgs">†</a></sup>

### blesh

[ToDo: Is this correct?]

```bash
nix-channel --update
nix-env -iA nixpkgs.blesh
```

[ToDo: Fix blesh-share. Describe the usage of blesh-share]

```bash
source "$(blesh-share)"/ble.sh --attach=none # does not work currently
...
[[ ${BLE_VERSION-} ]] && ble-attach
```
