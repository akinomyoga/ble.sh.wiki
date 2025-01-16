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

# A2. Terminal Settings

- [Ghostty](#ghostty)
- [iTerm2](#iterm2)
- [kitty](#kitty)
- [Konsole](#konsole)
- [Terminal.app (macOS)](#terminalapp)
- Terminal multiplexers: [Tmux](#tmux), [GNU Screen](#screen)
- Integrated terminals: [Emacs Terminal (eterm)](#eterm), [VSCode Terminal](#visual-studio-code-terminal)

## eterm

### Bugs

`eterm` has a bug that `IL` inserts a newline character at the current cursor
position instead of inserting an empty line in the current line. `eterm` has a
bug that `DL` performs <kbd>C-k</kbd> instead of removing the current line,
i.e., `DL` removes the characters in the line following the current position
and connect to the next line.

`eterm` had a bug in `RI`.  When the current position is at the last line, `RI`
scrolls down the terminal content by one line.  When the current position is at
the first line in the terminal display, `RI` does nothing. This seems to have
been fixed as of GNU Emacs 28.2.

`eterm` (GNU Emacs 28.2) has a bug in the bracketed-paste mode.  Emacs seems to
enable the bracketed-paste mode of the outer terminal by default, but the
terminal application inside `eterm` receives the starting marker `\e[200~` but
does not receive the ending marker `\e[201~` regardless of the bracketed-paste
mode of `eterm`.  This causes a problem in the terminal application where the
bracketed-paste mode fails to end and the application appears to block.  To
avoid this situation, the terminal application needs to ignore the starting
marker `\e[200~` inside `eterm`.

## ghostty

### 1. Initialization

Ghostty uses the same approach as kitty to inject its shell-integration
settings, and `ble.sh` has a workaround for it.  You may check [kitty's
corresponding section](#2-initialization-and-ble-attach).

## iTerm2

Information related to the key-sequence configuration is found in [\#33
(comment)](https://github.com/akinomyoga/ble.sh/issues/33#issuecomment-573400356).

## kitty

kitty's shell integration interferes with other shell settings.

### 1. Cursor shape and shell integration

kitty's shell integration tries to fix the cursor style to the blinking
vertical bar.  When you configure the cursor style using `ble-bind -m keymap
--cursor=NUM`, you will need to turn off kitty's cursor-style manipulation by
setting the following line in your `~/.config/kitty/kitty.conf`.

```
shell_integration = no-cursor
```

If you have already existing configurations for `shell_integration`, you can
append `no-cursor` separated by a space.  Or another option is to turn off
kitty's shell integration completely:

```
shell_integration = disabled
```

For details, you can reference [Configuration - Shell integration -
kitty](https://sw.kovidgoyal.net/kitty/shell-integration/#configuration).

### 2. Initialization and ble-attach

When kitty's shell integration is enabled, kitty changes the Bash startup file
from `~/.bashrc` to a shell-integration file kitty provides.  The user's
`~/.bashrc` is sourced from the shell-integration file. This means that, even
if you put `ble-attach` at the bottom of your `~/.bashrc`, it would not be run
at the end of the Bash startup file.  To avoid various issues caused by this
setup, when `ble.sh` detects the kitty's shell integration, it cancels
`ble-attach` and switches to the attaching strategy based on `PROMPT_ATTACH`.
The users usually do not need to care about this, but it is good to be aware of
this behavior in case there arises a problem with attaching to `ble.sh` on the
startup.

## konsole

The way to configure key sequences for `modifyOtherKeys` is described in [\#187
(comment)](https://github.com/akinomyoga/ble.sh/issues/187#issuecomment-1107551319).

The list of key sequences is available in
[§3.6.4](Manual-§3-Key-Binding#user-content-sec-modifyOtherKeys-manual).

## screen

The timeout of <kbd>ESC</kbd> is affected by the timeout of `tmux`, which can
be configured by the option `maptimeout`.  The unit is millisecond.

```sh
# ~/.screenrc

maptimeout 1
```

## Terminal.app

### 1. macOS security check

The file-system security check introduced in macOS 10.15 (Sequoia) may cause a
serious delay.  This could be worked around by turning off the security check
inside the terminal. See the article [Performance](Performance#macos--1015).

## tmux

To enable 256 colors, you need to set the default `TERM` to `tmux-256color` or
`xterm-256color`.

```sh
# ~/.tmux.conf

# Option 1: set default TERM as tmux-256color
set-option -g default-terminal tmux-256color

# Option 2: set default TERM as xterm-256color
set-option -g default-terminal xterm-256color
```

The timeout of <kbd>ESC</kbd> is affected by the timeout of `tmux`, which can
be configured by the option `escape-time`.  The unit is millisecond.

```sh
# ~/.tmux.conf

set -sg escape-time 1
```

For the correct terminal identification of outer terminals, one needs to
set the option `allow-passthrough` in `tmux >= 3.3`.

```sh
# ~/.tmux.conf (requires tmux >= 3.3)

set -g allow-passthrough on
```

To use the default cursor shape <kbd>DECSCUSR(0)</kbd> for the keymap cursor
shape (set by `ble-bind -m KEYMAP --cursor 0`), the default cursor shape needs
to be consistent with that of the outer terminal.  One needs set the default
cursor shape to the option `cursor-style`.

```sh
# ~/.tmux.conf (requires tmux >= 3.4)

set -g cursor-style blinking-block     # when 1 is the default of the outer terminal
set -g cursor-style block              # when 2 is the default of the outer terminal
set -g cursor-style blinking-underline # when 3 is the default of the outer terminal
set -g cursor-style underline          # when 4 is the default of the outer terminal
set -g cursor-style blinking-bar       # when 5 is the default of the outer terminal
set -g cursor-style bar                # when 6 is the default of the outer terminal
```

To enable `modifyOtherKeys` in `tmux`, the option `extended-keys` needs to be enabled.

```sh
# ~/.tmux.conf (requires tmux >= 3.2)

set -g extended-keys on
```

## Visual Studio Code Terminal

### 1. Keyboard configurations

There is a nice summary of the configuration for the integrated Terminal of VSCode on the following page:

- [Advanced Terminal Usage in Visual Studio Code](https://code.visualstudio.com/docs/terminal/advanced)

More keys can be sent to the terminal applications by enabling
`terminal.integrated.sendKeybindingsToShell`.  To disable VS Code's bindings
for VSCode Terminal one by one, one can add items to
`terminal.integrated.commandsToSkipShell`.

To configure the special key combinations

1. Open [Keyboard Shortcuts] editor by pressing <kbd>C-k C-s</kbd> or by
   opening the menu for [File]-[Preferences]-[Keyboard Shortcuts].
2. Open `keybindings.js` by pressing a button on the right side of the bar
   showing the "Keyboard Shortcuts" tab.
3. Add the following entry e.g. for <kbd>C-k</kbd>:


```js
{
    "key": "ctrl+k",
    "command": "workbench.action.terminal.sendSequence",
    "args": { "text": "\u000b" },
    "when": "terminalFocus"
}

```

Key combinations and sequences can be configured as follows. In VSCode
Terminal, the key combinations with <kbd>alt</kbd> needs to be configured
separately.

#### 1.1 Turning off `terminal.integrated.sendKeybindingsToShell`

To use modified <kbd>BS</kbd>, <kbd>TAB</kbd>, <kbd>RET</kbd>, <kbd>SPC</kbd>,
and <kbd>ESC</kbd>, first, **the config
`terminal.integrated.sendKeybindingsToShell` needs to be turned off**, and more
keys need to be manually configured.

To turn off the config, you can press <kbd>C-,</kbd> in VSCode or select menu
item [File]-[Preferences]-[Settings] to show the *Settings* tab.  In the text
box, you can input `terminal.integrated.sendKeybindingsToShell` to find the
item.  In the check box of the config item, you can remove the check if there
is a check mark.

The following settings can be put in your `keybindings.json` (see above
description) if you would like to send them to the terminal application without
`terminal.integrated.sendKeybindingsToShell`.  If you would like to keep some
of the key combinations for VSCode, you can drop the corresponding lines and
put the remaining ones to``keybindings.json`.

```js
{ "key": "ctrl+e",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0005"       }, "when": "terminalFocus" },
{ "key": "ctrl+f",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0006"       }, "when": "terminalFocus" },
{ "key": "ctrl+g",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0007"       }, "when": "terminalFocus" },
{ "key": "ctrl+j",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u000a"       }, "when": "terminalFocus" },
{ "key": "ctrl+k",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u000b"       }, "when": "terminalFocus" },
{ "key": "ctrl+m",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u000d"       }, "when": "terminalFocus" },
{ "key": "ctrl+p",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0010"       }, "when": "terminalFocus" },
{ "key": "ctrl+q",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0011"       }, "when": "terminalFocus" },
{ "key": "ctrl+alt+a", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0001" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+b", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0002" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+c", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0003" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+d", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0004" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+e", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0005" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+f", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0006" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+g", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0007" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+h", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0008" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+i", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0009" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+j", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000a" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+k", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000b" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+l", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000c" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+m", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000d" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+n", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000e" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+o", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u000f" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+p", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0010" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+q", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0011" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+r", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0012" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+s", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0013" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+t", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0014" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+u", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0015" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+v", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0016" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+w", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0017" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+x", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0018" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+y", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0019" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+z", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u001a" }, "when": "terminalFocus" },
```

#### 1.2 Modified control keys (<kbd>C-\<control\></kbd>, <kbd>C-S-\<control\></kbd>, <kbd>C-M-\<control\></kbd>, and <kbd>C-M-S-\<control\></kbd>)

As mentioned in the previous section,
`terminal.integrated.sendKeybindingsToShell` needs to be turned off to bind
these keys.  After turning it off, the modified special keys can be configured
as in the following table:

| kspec              | `key`                  | `text`                            | kspec                | `key`                        | `text`                            |
|:-------------------|:-----------------------|:----------------------------------|:---------------------|:-----------------------------|:----------------------------------|
| <kbd>C-BS</kbd>    | `"ctrl+backspace"`     | `"\u0008"`<sup>Note 1</sup>       | <kbd>C-S-BS</kbd>    | `"ctrl+shift+backspace"`     | `"\u001b[8;6u"`                   |
| <kbd>C-TAB</kbd>   | `"ctrl+tab"`           | `"\u001b[9;5u"`                   | <kbd>C-S-TAB</kbd>   | `"ctrl+shift+tab"`           | `"\u001b[9;6u"`                   |
| <kbd>C-RET</kbd>   | `"ctrl+enter"`         | `"\u001b[13;5u"`                  | <kbd>C-S-RET</kbd>   | `"ctrl+shift+enter"`         | `"\u001b[13;6u"`                  |
| <kbd>C-ESC</kbd>   | `"ctrl+escape"`        | `"\u001b[27;5u"`<sup>Note 2</sup> | <kbd>C-S-ESC</kbd>   | `"ctrl+shift+escape"`        | `"\u001b[27;6u"`<sup>Note 2</sup> |
| <kbd>C-SP</kbd>    | `"ctrl+space"`         | <sup>Note 3</sup>                 | <kbd>C-S-SP</kbd>    | `"ctrl+shift+space"`         | `"\u001b[32;6u"`                  |
| <kbd>C-M-BS</kbd>  | `"ctrl+alt+backspace"` | <sup>Note 3</sup>                 | <kbd>C-M-S-BS</kbd>  | `"ctrl+alt+shift+backspace"` | `"\u001b[8;8u"`                   |
| <kbd>C-M-TAB</kbd> | `"ctrl+alt+tab"`       | `"\u001b[9;7u"`                   | <kbd>C-M-S-TAB</kbd> | `"ctrl+alt+shift+tab"`       | `"\u001b[9;8u"`                   |
| <kbd>C-M-RET</kbd> | `"ctrl+alt+enter"`     | `"\u001b[13;7u"`                  | <kbd>C-M-S-RET</kbd> | `"ctrl+alt+shift+enter"`     | `"\u001b[13;8u"`                  |
| <kbd>C-M-ESC</kbd> | `"ctrl+alt+escape"`    | `"\u001b[27;5u"`<sup>Note 2</sup> | <kbd>C-M-S-ESC</kbd> | `"ctrl+alt+shift+escape"`    | `"\u001b[27;8u"`<sup>Note 2</sup> |
| <kbd>C-M-SP</kbd>  | `"ctrl+alt+space"`     | <kbd>Note 3</kbd>                 | <kbd>C-M-S-SP</kbd>  | `"ctrl+alt+shift+space"`     | `"\u001b[32;8u"`                  |

- Note 1: VSCode Terminal sends <kbd>C-w</kbd> by default when <kbd>C-BS</kbd>
  is pressed, which is not usual.  You can override it to send <kbd>C-h</kbd>
  (`"\u0008"`), <kbd>C-_</kbd> (`"\u001F"`), or <kbd>C-BS</kbd>
  (`"\u001b[8;5u"`).
- Note 2: In Windows, these keys are processed by the operating system by
  default, so they cannot be used anyway.
- Note 3: VSCode Terminal already sends desired sequences with these key
  combinations, so we don't have to change them.

An example for the actual setting in `keybindings.json` would become as follows:

```js
{ "key": "ctrl+backspace",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u0008"       }, "when": "terminalFocus" },
{ "key": "ctrl+tab",                 "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[9;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+enter",               "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[13;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+escape",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[27;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+backspace",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b\u0008" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+tab",             "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[9;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+enter",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[13;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+escape",          "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[27;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+backspace",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[8;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+tab",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[9;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+enter",         "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[13;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+escape",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[27;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+space",         "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[32;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+backspace", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[8;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+tab",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[9;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+enter",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[13;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+escape",    "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[27;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+space",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[32;8u" }, "when": "terminalFocus" },
```

#### 1.3 Modified numbers (<kbd>C-\<digit\></kbd>, <kbd>C-S-\<digit\></kbd>, <kbd>C-M-\<digit\></kbd>, and <kbd>C-M-S-\<digit\></kbd>)

| kspec            | `key`          | `text`           | kspec              | `key`                | `text`           |
|:-----------------|:---------------|:-----------------|:-------------------|:---------------------|:-----------------|
| <kbd>C-0</kbd>   | `"ctrl+0"`     | `"\u001b[48;5u"` | <kbd>C-S-0</kbd>   | `"ctrl+shift+0"`     | `"\u001b[48;6u"` |
| <kbd>C-1</kbd>   | `"ctrl+1"`     | `"\u001b[49;5u"` | <kbd>C-S-1</kbd>   | `"ctrl+shift+1"`     | `"\u001b[49;6u"` |
| <kbd>C-2</kbd>   | `"ctrl+2"`     | `"\u001b[50;5u"` | <kbd>C-S-2</kbd>   | `"ctrl+shift+2"`     | `"\u001b[50;6u"` |
| <kbd>C-3</kbd>   | `"ctrl+3"`     | `"\u001b[51;5u"` | <kbd>C-S-3</kbd>   | `"ctrl+shift+3"`     | `"\u001b[51;6u"` |
| <kbd>C-4</kbd>   | `"ctrl+4"`     | `"\u001b[52;5u"` | <kbd>C-S-4</kbd>   | `"ctrl+shift+4"`     | `"\u001b[52;6u"` |
| <kbd>C-5</kbd>   | `"ctrl+5"`     | `"\u001b[53;5u"` | <kbd>C-S-5</kbd>   | `"ctrl+shift+5"`     | `"\u001b[53;6u"` |
| <kbd>C-6</kbd>   | `"ctrl+6"`     | `"\u001b[54;5u"` | <kbd>C-S-6</kbd>   | `"ctrl+shift+6"`     | `"\u001b[54;6u"` |
| <kbd>C-7</kbd>   | `"ctrl+7"`     | `"\u001b[55;5u"` | <kbd>C-S-7</kbd>   | `"ctrl+shift+7"`     | `"\u001b[55;6u"` |
| <kbd>C-8</kbd>   | `"ctrl+8"`     | `"\u001b[56;5u"` | <kbd>C-S-8</kbd>   | `"ctrl+shift+8"`     | `"\u001b[56;6u"` |
| <kbd>C-9</kbd>   | `"ctrl+9"`     | `"\u001b[57;5u"` | <kbd>C-S-9</kbd>   | `"ctrl+shift+9"`     | `"\u001b[57;6u"` |
| <kbd>C-M-0</kbd> | `"ctrl+alt+0"` | `"\u001b[48;7u"` | <kbd>C-M-S-0</kbd> | `"ctrl+alt+shift+0"` | `"\u001b[48;8u"` |
| <kbd>C-M-1</kbd> | `"ctrl+alt+1"` | `"\u001b[49;7u"` | <kbd>C-M-S-1</kbd> | `"ctrl+alt+shift+1"` | `"\u001b[49;8u"` |
| <kbd>C-M-2</kbd> | `"ctrl+alt+2"` | `"\u001b[50;7u"` | <kbd>C-M-S-2</kbd> | `"ctrl+alt+shift+2"` | `"\u001b[50;8u"` |
| <kbd>C-M-3</kbd> | `"ctrl+alt+3"` | `"\u001b[51;7u"` | <kbd>C-M-S-3</kbd> | `"ctrl+alt+shift+3"` | `"\u001b[51;8u"` |
| <kbd>C-M-4</kbd> | `"ctrl+alt+4"` | `"\u001b[52;7u"` | <kbd>C-M-S-4</kbd> | `"ctrl+alt+shift+4"` | `"\u001b[52;8u"` |
| <kbd>C-M-5</kbd> | `"ctrl+alt+5"` | `"\u001b[53;7u"` | <kbd>C-M-S-5</kbd> | `"ctrl+alt+shift+5"` | `"\u001b[53;8u"` |
| <kbd>C-M-6</kbd> | `"ctrl+alt+6"` | `"\u001b[54;7u"` | <kbd>C-M-S-6</kbd> | `"ctrl+alt+shift+6"` | `"\u001b[54;8u"` |
| <kbd>C-M-7</kbd> | `"ctrl+alt+7"` | `"\u001b[55;7u"` | <kbd>C-M-S-7</kbd> | `"ctrl+alt+shift+7"` | `"\u001b[55;8u"` |
| <kbd>C-M-8</kbd> | `"ctrl+alt+8"` | `"\u001b[56;7u"` | <kbd>C-M-S-8</kbd> | `"ctrl+alt+shift+8"` | `"\u001b[56;8u"` |
| <kbd>C-M-9</kbd> | `"ctrl+alt+9"` | `"\u001b[57;7u"` | <kbd>C-M-S-9</kbd> | `"ctrl+alt+shift+9"` | `"\u001b[57;8u"` |

```js
{ "key": "ctrl+0",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[48;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+1",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[49;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+2",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[50;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+3",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[51;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+4",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[52;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+5",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[53;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+6",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[54;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+7",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[55;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+8",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[56;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+9",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[57;5u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+0",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[48;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+1",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[49;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+2",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[50;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+3",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[51;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+4",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[52;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+5",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[53;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+6",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[54;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+7",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[55;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+8",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[56;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+9",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[57;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+0",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[48;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+1",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[49;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+2",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[50;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+3",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[51;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+4",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[52;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+5",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[53;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+6",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[54;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+7",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[55;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+8",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[56;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+9",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[57;7u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+0", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[48;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+1", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[49;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+2", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[50;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+3", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[51;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+4", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[52;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+5", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[53;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+6", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[54;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+7", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[55;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+8", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[56;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+9", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[57;8u" }, "when": "terminalFocus" },
```

#### 1.4 Modified letters (<kbd>C-S-\<letter\></kbd> and <kbd>C-M-S-\<Digits\></kbd>)

| kspec            | `key`            | `text`            | kspec              | `key`                | `text`            |
|:-----------------|:-----------------|:------------------|:-------------------|:---------------------|:------------------|
| <kbd>C-S-a</kbd> | `"ctrl+shift+a"` | `"\u001b[97;6u"`  | <kbd>C-M-S-a</kbd> | `"ctrl+alt+shift+a"` | `"\u001b[97;8u"`  |
| <kbd>C-S-b</kbd> | `"ctrl+shift+b"` | `"\u001b[98;6u"`  | <kbd>C-M-S-b</kbd> | `"ctrl+alt+shift+b"` | `"\u001b[98;8u"`  |
| <kbd>C-S-c</kbd> | `"ctrl+shift+c"` | `"\u001b[99;6u"`  | <kbd>C-M-S-c</kbd> | `"ctrl+alt+shift+c"` | `"\u001b[99;8u"`  |
| <kbd>C-S-d</kbd> | `"ctrl+shift+d"` | `"\u001b[100;6u"` | <kbd>C-M-S-d</kbd> | `"ctrl+alt+shift+d"` | `"\u001b[100;8u"` |
| <kbd>C-S-e</kbd> | `"ctrl+shift+e"` | `"\u001b[101;6u"` | <kbd>C-M-S-e</kbd> | `"ctrl+alt+shift+e"` | `"\u001b[101;8u"` |
| <kbd>C-S-f</kbd> | `"ctrl+shift+f"` | `"\u001b[102;6u"` | <kbd>C-M-S-f</kbd> | `"ctrl+alt+shift+f"` | `"\u001b[102;8u"` |
| <kbd>C-S-g</kbd> | `"ctrl+shift+g"` | `"\u001b[103;6u"` | <kbd>C-M-S-g</kbd> | `"ctrl+alt+shift+g"` | `"\u001b[103;8u"` |
| <kbd>C-S-h</kbd> | `"ctrl+shift+h"` | `"\u001b[104;6u"` | <kbd>C-M-S-h</kbd> | `"ctrl+alt+shift+h"` | `"\u001b[104;8u"` |
| <kbd>C-S-i</kbd> | `"ctrl+shift+i"` | `"\u001b[105;6u"` | <kbd>C-M-S-i</kbd> | `"ctrl+alt+shift+i"` | `"\u001b[105;8u"` |
| <kbd>C-S-j</kbd> | `"ctrl+shift+j"` | `"\u001b[106;6u"` | <kbd>C-M-S-j</kbd> | `"ctrl+alt+shift+j"` | `"\u001b[106;8u"` |
| <kbd>C-S-k</kbd> | `"ctrl+shift+k"` | `"\u001b[107;6u"` | <kbd>C-M-S-k</kbd> | `"ctrl+alt+shift+k"` | `"\u001b[107;8u"` |
| <kbd>C-S-l</kbd> | `"ctrl+shift+l"` | `"\u001b[108;6u"` | <kbd>C-M-S-l</kbd> | `"ctrl+alt+shift+l"` | `"\u001b[108;8u"` |
| <kbd>C-S-m</kbd> | `"ctrl+shift+m"` | `"\u001b[109;6u"` | <kbd>C-M-S-m</kbd> | `"ctrl+alt+shift+m"` | `"\u001b[109;8u"` |
| <kbd>C-S-n</kbd> | `"ctrl+shift+n"` | `"\u001b[110;6u"` | <kbd>C-M-S-n</kbd> | `"ctrl+alt+shift+n"` | `"\u001b[110;8u"` |
| <kbd>C-S-o</kbd> | `"ctrl+shift+o"` | `"\u001b[111;6u"` | <kbd>C-M-S-o</kbd> | `"ctrl+alt+shift+o"` | `"\u001b[111;8u"` |
| <kbd>C-S-p</kbd> | `"ctrl+shift+p"` | `"\u001b[112;6u"` | <kbd>C-M-S-p</kbd> | `"ctrl+alt+shift+p"` | `"\u001b[112;8u"` |
| <kbd>C-S-q</kbd> | `"ctrl+shift+q"` | `"\u001b[113;6u"` | <kbd>C-M-S-q</kbd> | `"ctrl+alt+shift+q"` | `"\u001b[113;8u"` |
| <kbd>C-S-r</kbd> | `"ctrl+shift+r"` | `"\u001b[114;6u"` | <kbd>C-M-S-r</kbd> | `"ctrl+alt+shift+r"` | `"\u001b[114;8u"` |
| <kbd>C-S-s</kbd> | `"ctrl+shift+s"` | `"\u001b[115;6u"` | <kbd>C-M-S-s</kbd> | `"ctrl+alt+shift+s"` | `"\u001b[115;8u"` |
| <kbd>C-S-t</kbd> | `"ctrl+shift+t"` | `"\u001b[116;6u"` | <kbd>C-M-S-t</kbd> | `"ctrl+alt+shift+t"` | `"\u001b[116;8u"` |
| <kbd>C-S-u</kbd> | `"ctrl+shift+u"` | `"\u001b[117;6u"` | <kbd>C-M-S-u</kbd> | `"ctrl+alt+shift+u"` | `"\u001b[117;8u"` |
| <kbd>C-S-v</kbd> | `"ctrl+shift+v"` | `"\u001b[118;6u"` | <kbd>C-M-S-v</kbd> | `"ctrl+alt+shift+v"` | `"\u001b[118;8u"` |
| <kbd>C-S-w</kbd> | `"ctrl+shift+w"` | `"\u001b[119;6u"` | <kbd>C-M-S-w</kbd> | `"ctrl+alt+shift+w"` | `"\u001b[119;8u"` |
| <kbd>C-S-x</kbd> | `"ctrl+shift+x"` | `"\u001b[120;6u"` | <kbd>C-M-S-x</kbd> | `"ctrl+alt+shift+x"` | `"\u001b[120;8u"` |
| <kbd>C-S-y</kbd> | `"ctrl+shift+y"` | `"\u001b[121;6u"` | <kbd>C-M-S-y</kbd> | `"ctrl+alt+shift+y"` | `"\u001b[121;8u"` |
| <kbd>C-S-z</kbd> | `"ctrl+shift+z"` | `"\u001b[122;6u"` | <kbd>C-M-S-z</kbd> | `"ctrl+alt+shift+z"` | `"\u001b[122;8u"` |

```js
{ "key": "ctrl+shift+a",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[97;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+b",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[98;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+c",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[99;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+d",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[100;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+e",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[101;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+f",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[102;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+g",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[103;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+h",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[104;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+i",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[105;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+j",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[106;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+k",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[107;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+l",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[108;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+m",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[109;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+n",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[110;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+o",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[111;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+p",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[112;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+q",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[113;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+r",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[114;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+s",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[115;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+t",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[116;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+u",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[117;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+v",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[118;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+w",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[119;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+x",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[120;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+y",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[121;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+z",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[122;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+a", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[97;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+b", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[98;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+c", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[99;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+d", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[100;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+e", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[101;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+f", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[102;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+g", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[103;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+h", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[104;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+i", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[105;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+j", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[106;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+k", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[107;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+l", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[108;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+m", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[109;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+n", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[110;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+o", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[111;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+p", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[112;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+q", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[113;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+r", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[114;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+s", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[115;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+t", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[116;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+u", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[117;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+v", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[118;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+w", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[119;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+x", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[120;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+y", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[121;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+z", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[122;8u" }, "when": "terminalFocus" },
```

#### 1.5 Modified symbols (<kbd>C-\<symbol\></kbd>, <kbd>C-S-\<symbol\></kbd>, <kbd>C-M-\<symbol\></kbd>, and <kbd>C-M-S-\<symbol\></kbd>) (Japanese/Windows)

The symbol keys may largely depend on the system and the keyboard. The
following is an example for Japanese keyboard on Windows.

| kspec            | `key`                 | `text`           | kspec               | `key`                       | `text`            |
|:-----------------|:----------------------|:-----------------|:--------------------|:----------------------------|:------------------|
| <kbd>C-,</kbd>   | `"ctrl+,"`            | `"\u001b[44;5u"` | <kbd>C-S-,</kbd>    | `"ctrl+shift+,"`            | `"\u001b[44;6u"`  |
| <kbd>C--</kbd>   | `"ctrl+-"`            | `"\u001b[45;5u"` | <kbd>C-S--</kbd>    | `"ctrl+shift+-"`            | `"\u001b[45;6u"`  |
| <kbd>C-.</kbd>   | `"ctrl+."`            | `"\u001b[46;5u"` | <kbd>C-S-.</kbd>    | `"ctrl+shift+."`            | `"\u001b[46;6u"`  |
| <kbd>C-/</kbd>   | `"ctrl+/"`            | `"\u001b[47;5u"` | <kbd>C-S-/</kbd>    | `"ctrl+shift+/"`            | `"\u001b[47;6u"`  |
| <kbd>C-:</kbd>   | `"ctrl+oem_1"`        | `"\u001b[58;5u"` | <kbd>C-S-:</kbd>    | `"ctrl+shift+oem_1"`        | `"\u001b[58;6u"`  |
| <kbd>C-;</kbd>   | `"ctrl+oem_plus"`     | `"\u001b[59;5u"` | <kbd>C-S-:</kbd>    | `"ctrl+shift+oem_plus"`     | `"\u001b[59;6u"`  |
|                  |                       |                  | <kbd>C-S-[</kbd>    | `"ctrl+shift+oem_4"`        | `"\u001b[123;6u"` |
|                  |                       |                  | <kbd>C-S-\\</kbd>   | `"ctrl+shift+\\"`           | `"\u001b[124;6u"` |
|                  |                       |                  | <kbd>C-S-]</kbd>    | `"ctrl+shift+oem_6"`        | `"\u001b[123;6u"` |
|                  |                       |                  | <kbd>C-S-^</kbd>    | `"ctrl+shift+oem_7"`        | `"\u001b[126;6u"` |
| <kbd>C-M-,</kbd> | `"ctrl+alt+,"`        | `"\u001b[44;7u"` | <kbd>C-M-S-,</kbd>  | `"ctrl+alt+shift+,"`        | `"\u001b[44;8u"`  |
| <kbd>C-M--</kbd> | `"ctrl+alt+-"`        | `"\u001b[45;7u"` | <kbd>C-M-S--</kbd>  | `"ctrl+alt+shift+-"`        | `"\u001b[45;8u"`  |
| <kbd>C-M-.</kbd> | `"ctrl+alt+."`        | `"\u001b[46;7u"` | <kbd>C-M-S-.</kbd>  | `"ctrl+alt+shift+."`        | `"\u001b[46;8u"`  |
| <kbd>C-M-/</kbd> | `"ctrl+alt+/"`        | `"\u001b[47;7u"` | <kbd>C-M-S-/</kbd>  | `"ctrl+alt+shift+/"`        | `"\u001b[47;8u"`  |
| <kbd>C-M-:</kbd> | `"ctrl+alt+oem_1"`    | `"\u001b[58;7u"` | <kbd>C-M-S-:</kbd>  | `"ctrl+alt+shift+oem_1"`    | `"\u001b[58;8u"`  |
| <kbd>C-M-;</kbd> | `"ctrl+alt+oem_plus"` | `"\u001b[59;7u"` | <kbd>C-M-S-:</kbd>  | `"ctrl+alt+shift+oem_plus"` | `"\u001b[59;8u"`  |
|                  |                       |                  | <kbd>C-M-S-[</kbd>  | `"ctrl+alt+shift+oem_4"`    | `"\u001b[123;8u"` |
|                  |                       |                  | <kbd>C-M-S-\\</kbd> | `"ctrl+alt+shift+\\"`       | `"\u001b[124;8u"` |
|                  |                       |                  | <kbd>C-M-S-]</kbd>  | `"ctrl+alt+shift+oem_6"`    | `"\u001b[123;8u"` |
|                  |                       |                  | <kbd>C-M-S-^</kbd>  | `"ctrl+alt+shift+oem_7"`    | `"\u001b[126;8u"` |

```js
{ "key": "ctrl+,",                  "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[44;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+-",                  "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[45;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+.",                  "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[46;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+/",                  "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[47;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+oem_1",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[58;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+oem_plus",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[59;5u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+,",            "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[44;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+-",            "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[45;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+.",            "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[46;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+/",            "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[47;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+oem_1",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[58;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+oem_plus",     "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[59;6u"  }, "when": "terminalFocus" },
{ "key": "ctrl+shift+oem_4",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[123;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+\\",           "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[124;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+oem_6",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[123;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+shift+oem_7",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[126;6u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+,",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[44;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+-",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[45;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+.",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[46;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+/",              "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[47;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+oem_1",          "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[58;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+oem_plus",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[59;7u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+,",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[44;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+-",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[45;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+.",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[46;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+/",        "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[47;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+oem_1",    "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[58;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+oem_plus", "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[59;8u"  }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+oem_4",    "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[123;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+\\",       "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[124;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+oem_6",    "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[123;8u" }, "when": "terminalFocus" },
{ "key": "ctrl+alt+shift+oem_7",    "command": "workbench.action.terminal.sendSequence", "args": { "text": "\u001b[126;8u" }, "when": "terminalFocus" },
```

### 2. Initialization

VSCode Terminal uses a similar approach as kitty to inject its
shell-integration settings if enabled, and ble.sh has a workaround for it.  You
may check [kitty's corresponding section](#Initialization and ble-attach).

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
