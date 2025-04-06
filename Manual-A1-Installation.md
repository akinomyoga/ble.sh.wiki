[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]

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

## Nix (nixpkgs)<sup><a id="nixpkgs" href="#user-content-nixpkgs">†</a></sup>

### blesh

#### Install manually

Use either `nix-env` or `nix profile` to install blesh.

```bash
$ nix-env -iA blesh
$ nix profile install nixpkgs#blesh
```

Or add to `configuration.nix` if using NixOS.

```nix
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    blesh
  ];
}
```

`blesh` package provides `blesh-share` executable, which echoes the directory path in which `ble.sh` is installed.
You can use it to configure ble.sh in your `~/.bashrc`.

```bash
# ~/.bashrc
source "$(blesh-share)"/ble.sh --attach=none # does not work currently
...
[[ ! ${BLE_VERSION-} ]] || ble-attach
```

#### Install with [home-manager](https://github.com/nix-community/home-manager)

##### Option 1: Packages

```nix
{pkgs, ...}: {
  home.packages = with pkgs; [
    blesh
  ];
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      [[ $- == *i* ]] && source "$(blesh-share)"/ble.sh --noattach
      ...
      [[ ! ''${BLE_VERSION-} ]] || ble-attach
    '';
  };
}
```

##### Option 2: Programs

**[ToDo: Waiting for [home-manager#3238](https://github.com/nix-community/home-manager/pull/3238) to be merged]**

Home-manager automatically configures ble.sh.
The minimum configuration is as follows:

```nix
{pkgs, ...}: {
  programs.bash.enable = true;
  programs.blesh.enable = true;
}
```

You can configure ble.sh options in a manner of home-manager:

```nix
{pkgs, ...}: {
  programs.blesh = {
    enable = true;
    options = {
      prompt_ps1_transient = "trim:same-dir";
      prompt_ruler = "empty-line";
    };
    blercExtra = ''
      function my/complete-load-hook {
        bleopt complete_auto_history=
        bleopt complete_ambiguous=
        bleopt complete_menu_maxlines=10
      };
      blehook/eval-after-load complete my/complete-load-hook
    '';
  };
}
```

See [home-manager's documentation](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.blesh.enable) for any other options available.

----
[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]
