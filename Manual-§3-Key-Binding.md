[ [[日本語|説明書-§3-キーバインディング]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| **§3 Bind**
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]

# 3. Key Binding

## 3.1 Key specifier (<i>kspec</i>) / Keyseq specifier (<i>kspecs</i>)<a id="sec-kspecs" href="#user-content-sec-kspecs">†</a></sup>

In `ble.sh`, received "byte sequences" of user inputs are decoded into "character sequences", and then they are decoded into "key sequences".
Key specifier (<i>kspec</i>) is a common text representation of a byte, a character or a key.
The key specifier has the form with a key name (<i>keyname</i>) preceded by zero or more modifiers such as <kbd>C-</kbd> and <kbd>M-</kbd>.
The modifiers have the form "(a character) + `-`". The available modifiers are listed in the following table.

| Modifier spec | Modifier key   |
|:-------------:|:--------------:|
| <kbd>S-</kbd> | Shift key      |
| <kbd>C-</kbd> | Control key    |
| <kbd>M-</kbd> | Meta key       |
| <kbd>A-</kbd> | Alter key      |
| <kbd>s-</kbd> | Super key      |
| <kbd>H-</kbd> | Hyper key      |

Note that Alter, Super and Hyper modifiers are usually not used because most terminals does not support them.
Even if the keyboard has an alter key, usually it is treated as a Meta key by terminals.

<i>keyname</i> is a non-empty string composed of non-space characters that represents a character input or a key input.
When <i>keyname</i> is a single character, it represents the input of that character.
For example, <kbd>C-M--</kbd> represents the input "Control + Meta + `-`".
When <i>keyname</i> has the form <kbd>U+hhhh</kbd> where `h` is a hexadeicimal digit, it specifies a character by Unicode.
When <i>keyname</i> is a string with more than one character, it represents a special character, a control character or a function key.

The following table shows <i>keyname</i>s for special characters.

| <i>keyname</i>                | Char code  | <i>keyname</i>  | Char code |
|:-----------------------------:|:----------:|:---------------:|:---------:|
| <kbd>SP</kbd>                 | 32 (space) | <kbd>DEL</kbd>  | 127       |

<i>keyname</i>s for C0 control characters are summarized in the following table.
<kbd>HT</kbd> and <kbd>CR</kbd> are treated as aliases of <kbd>TAB</kbd> and <kbd>RET</kbd>, respectively.
These control characters (originally received as characters) are converted to keys <kbd>C-@</kbd>, <kbd>C-a</kbd>...<kbd>C-z</kbd>, <kbd>C-[</kbd>,
<kbd>C-\\</kbd>, <kbd>C-]</kbd>, <kbd>C-^</kbd>, <kbd>C-_</kbd> during decoding to key sequences, so **normally they cannot appear directly in key sequences**.

| <i>keyname</i>                | Char code | <i>keyname</i>  | Char code |
|:-----------------------------:|:---------:|:---------------:|:---------:|
| <kbd>NUL</kbd>                | 0         | <kbd>DLE</kbd>  | 16        |
| <kbd>SOH</kbd>                | 1         | <kbd>DC1</kbd>  | 17        |
| <kbd>STX</kbd>                | 2         | <kbd>DC2</kbd>  | 18        |
| <kbd>ETX</kbd>                | 3         | <kbd>DC3</kbd>  | 19        |
| <kbd>EOT</kbd>                | 4         | <kbd>DC4</kbd>  | 20        |
| <kbd>ENQ</kbd>                | 5         | <kbd>NAK</kbd>  | 21        |
| <kbd>ACK</kbd>                | 6         | <kbd>SYN</kbd>  | 22        |
| <kbd>BEL</kbd>                | 7         | <kbd>ETB</kbd>  | 23        |
| <kbd>BS</kbd>                 | 8         | <kbd>CAN</kbd>  | 24        |
| <kbd>HT</kbd>, <kbd>TAB</kbd> | 9         | <kbd>EM</kbd>   | 25        |
| <kbd>LF</kbd>                 | 10        | <kbd>SUB</kbd>  | 26        |
| <kbd>VT</kbd>                 | 11        | <kbd>ESC</kbd>  | 27        |
| <kbd>FF</kbd>                 | 12        | <kbd>FS</kbd>   | 28        |
| <kbd>CR</kbd>, <kbd>RET</kbd> | 13        | <kbd>GS</kbd>   | 29        |
| <kbd>SO</kbd>                 | 14        | <kbd>RS</kbd>   | 30        |
| <kbd>SI</kbd>                 | 15        | <kbd>US</kbd>   | 31        |

<i>keyname</i>s for C1 control characters are shown below.

| <i>keyname</i>                | Char code | <i>keyname</i>  | Char code |
|:-----------------------------:|:---------:|:---------------:|:---------:|
| <kbd>PAD</kbd>                | 128       | <kbd>DCS</kbd>  | 144       |
| <kbd>HOP</kbd>                | 129       | <kbd>PU1</kbd>  | 145       |
| <kbd>BPH</kbd>                | 130       | <kbd>PU2</kbd>  | 146       |
| <kbd>NBH</kbd>                | 131       | <kbd>STS</kbd>  | 147       |
| <kbd>IND</kbd>                | 132       | <kbd>CCH</kbd>  | 148       |
| <kbd>NEL</kbd>                | 133       | <kbd>MW</kbd>   | 149       |
| <kbd>SSA</kbd>                | 134       | <kbd>SPA</kbd>  | 150       |
| <kbd>ESA</kbd>                | 135       | <kbd>EPA</kbd>  | 151       |
| <kbd>HTS</kbd>                | 136       | <kbd>SOS</kbd>  | 152       |
| <kbd>HTJ</kbd>                | 137       | <kbd>SGCI</kbd> | 153       |
| <kbd>VTS</kbd>                | 138       | <kbd>SCI</kbd>  | 154       |
| <kbd>PLD</kbd>                | 139       | <kbd>CSI</kbd>  | 155       |
| <kbd>PLU</kbd>                | 140       | <kbd>ST</kbd>   | 156       |
| <kbd>RI</kbd>                 | 141       | <kbd>OSC</kbd>  | 157       |
| <kbd>SS2</kbd>                | 142       | <kbd>PM</kbd>   | 158       |
| <kbd>SS3</kbd>                | 143       | <kbd>APC</kbd>  | 159       |

<i>keyname</i>s which represent the modifier keys themselves are shown in the following table.

| <i>keyname</i>     | Description |
|:------------------:|:-----------:|
| <kbd>shift</kbd>   | Shift key   |
| <kbd>control</kbd> | Control key |
| <kbd>meta</kbd>    | Meta key    |
| <kbd>alter</kbd>   | Alter key   |
| <kbd>super</kbd>   | Super key   |
| <kbd>hyper</kbd>   | Hyper key   |

<i>keyname</i>s which represent other function keys are listed in the following table.

| <i>keyname</i>               | Description                |
|:----------------------------:|:---------------------------|
| <kbd>insert</kbd>            | Insert key                 |
| <kbd>delete</kbd>            | Delete key                 |
| <kbd>home</kbd>              | Home key                   |
| <kbd>end</kbd>               | End key                    |
| <kbd>prior</kbd>             | PageUp key                 |
| <kbd>next</kbd>              | PageDown key               |
| <kbd>up</kbd>                | ↑ (Up) key                |
| <kbd>down</kbd>              | ↓ (Down) key              |
| <kbd>left</kbd>              | ← (Left) key              |
| <kbd>right</kbd>             | → (Right) key             |
| <kbd>f1</kbd>-<kbd>f20</kbd> | Function key               |
| <kbd>paste\_begin</kbd>      | Bracketed Paste Mode Begin |
| <kbd>paste\_end</kbd>        | Bracketed Paste Mode End   |

<i>keyname</i>s for the special keys internally used in `ble.sh` is shown in the following table.

| <i>keyname</i>                    | Description                                    |
|:---------------------------------:|:-----------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>        | (See the section of Keymap)                    |
| <kbd>\_\_default\_\_</kbd>        | (See the section of Keymap)                    |
| <kbd>\_\_batch\_char\_\_</kbd>    | (See the section of Keymap)                    |
| <kbd>\_\_before\_widget\_\_</kbd> | (See the section of Keymap)                    |
| <kbd>\_\_after\_widget\_\_</kbd>  | (See the section of Keymap)                    |
| <kbd>\_\_attach\_\_</kbd>         | (See the section of Keymap)                    |
| <kbd>\_\_detach\_\_</kbd>         | (See the section of Keymap)                    |
| <kbd>\_\_ignore\_\_</kbd>         | (Internal) Already processed. Ignored later    |
| <kbd>\_\_error\_\_</kbd>          | (Internal) Unrecognized CSI sequences          |
| <kbd>@ESC</kbd>                   | (Internal) Character to represent isolated ESC |
| <kbd>@NUL</kbd>                   | (Internal) Character for encoding NUL          |


Key sequence specifier (<i>kspecs</i>) is a string that represents a sequence of key inputs.
The keyseq specifier contains one or more key specifiers (<i>kspec</i>) separated by spaces.
For example, the <i>kspecs</i> "<kbd>C-x C-r</kbd>" means the inputs of "Control + `x` followed by Control + `r`".

### 3.1.1 Representation of RET, ESC, TAB, BS, DEL, and C-BS<a id="sec-kspecs-ret" href="#user-content-sec-kspecs-ret">†</a></sup>

As already mentioned, in terminal-to-host communication, control 
characters are used to represent keys with Control modifier
(<kbd>C-@</kbd>, <kbd>C-a</kbd>...<kbd>C-z</kbd>, <kbd>C-[</kbd>,
<kbd>C-\\</kbd>, <kbd>C-]</kbd>, <kbd>C-^</kbd>, <kbd>C-_</kbd>).
For this reason, the keys in the user keyboard related to control characters are transmitted
as different keys with the Control modifier.
When the terminal supports `modifyOtherKeys` mode and it is enabled,
these keys may be transmitted as the original control character.
The following table summarizes such keys.
Note that the actual bytes transmitted may be different depending on your terminal.

| Key                                      | Usually transmitted as                                             | In `modifyOtherKeys` mode         |
|:----------------------------------------:|:------------------------------------------------------------------:|:---------------------------------:|
| <kbd>Return</kbd>, <kbd>Enter</kbd>      | <kbd>C-m</kbd>                                                     | <kbd>RET</kbd>                    |
| <kbd>Tab</kbd>                           | <kbd>C-i</kbd>                                                     | <kbd>TAB</kbd>                    |
| <kbd>Escape</kbd>                        | <kbd>C-[</kbd>                                                     | <kbd>ESC</kbd>                    |
| <kbd>Backspace</kbd>, <kbd>DEL</kbd>     | <kbd>C-?</kbd> (or <kbd>C-h</kbd>)                                 | <kbd>BS</kbd>, <kbd>DEL</kbd>     |
| <kbd>C-Backspace</kbd>, <kbd>C-DEL</kbd> | <kbd>C-h</kbd> (or <kbd>C-?</kbd>, <kbd>C-_</kbd>, <kbd>C-w</kbd>) | <kbd>C-BS</kbd>, <kbd>C-DEL</kbd> |

In particular, <kbd>Backspace</kbd> and <kbd>C-Backspace</kbd> largely depend on the terminal you use.
Here is the summary of the escape codes for <kbd>Backspace</kbd> and <kbd>C-Backspace</kbd> in different terminals:


| <kbd>Backspace</kbd> | <kbd>C-Backspace</kbd> | Terminal                                                                                                                          |
|:--------------------:|:----------------------:|:---------------------------------------------------------------------------------------------------------------------------------:|
| <kbd>C-?</kbd>       | <kbd>C-h</kbd>         | Linux console, mintty, xterm, konsole, terminator, cygwin (pcon), Windows terminal, rxvt, urxvt, GNOME Terminal, alacritty, kitty |
| <kbd>C-?</kbd>       | <kbd>C-?</kbd>         | FreeBSD console, lxterminal, termit                                                                                               |
| <kbd>C-?</kbd>       | <kbd>C-w</kbd>         | VSCode Terminal                                                                                                                   |
| <kbd>C-?</kbd>       | <kbd>C-_</kbd>         | contra                                                                                                                            |
| <kbd>C-h</kbd>       | <kbd>C-h</kbd>         | Solaris console, terminology, RLogin                                                                                              |
| <kbd>C-h</kbd>       | <kbd>C-?</kbd>         | Minix console, Poderosa                                                                                                           |

For these keys, it is recommended to bind widgets to both representations.

```bash
# Examples

ble-bind -m emacs -f 'C-m' accept-single-line-or-newline
ble-bind -m emacs -f 'RET' accept-single-line-or-newline

ble-bind -m vi_imap -f 'C-i' 'vi_imap/complete'
ble-bind -m vi_imap -f 'TAB' 'vi_imap/complete'

ble-bind -m vi_imap -f 'ESC' 'vi_imap/normal-mode'
ble-bind -m vi_imap -f 'C-[' 'vi_imap/normal-mode'

# Backspace
ble-bind -m emacs -f 'C-?' 'delete-region-or delete-backward-char'
ble-bind -m emacs -f 'DEL' 'delete-region-or delete-backward-char'
ble-bind -m emacs -f 'C-h' 'delete-region-or delete-backward-char'
ble-bind -m emacs -f 'BS'  'delete-region-or delete-backward-char'

# Control-Backspace (for typical modern terminals)
ble-bind -m emacs -f 'C-h'   'emacs/undo'
ble-bind -m emacs -f 'C-DEL' 'emacs/undo'
ble-bind -m emacs -f 'C-BS'  'emacs/undo'

# Control Backspace (FreeBSD console, Minix console, lxterminal, termit, Poderosa)
ble-bind -m emacs -f 'C-?'   'emacs/undo'
ble-bind -m emacs -f 'C-DEL' 'emacs/undo'
ble-bind -m emacs -f 'C-BS'  'emacs/undo'

# Control Backspace (VSCode terminal)
ble-bind -m emacs -f 'C-w'   'emacs/undo'
ble-bind -m emacs -f 'C-DEL' 'emacs/undo'
ble-bind -m emacs -f 'C-BS'  'emacs/undo'

# Control Backspace (contra)
ble-bind -m emacs -f 'C-_'   'emacs/undo'
ble-bind -m emacs -f 'C-DEL' 'emacs/undo'
ble-bind -m emacs -f 'C-BS'  'emacs/undo'

```

For <kbd>Escape</kbd> (<kbd>C-[</kbd>/<kbd>ESC</kbd>), one should also check [§3.5](#user-content-sec-esc-reception).

## 3.2 Widget (<i>widget</i>)

In `ble.sh`, every user inputs are eventually handled by executing corresponding <i>widget</i>s.
Each widget has a name and implemented as a shell function `ble/widget/WidgetName` where `WidgetName` is the name of the widget.
Each widget will be explained in related sections.
If you want to design your own widgets, please see also "[[Design widgets|Devel-§1-Design-widgets]]".

## 3.3 Keymap (<i>keymap</i>)

Keymap is a dictionary containing the mapping from a key sequence (<i>kspecs</i>)
to a widget which should be called for that key sequence.
Each mode has a corresponding keymap.
Each keymap has a name which has the form of C identifier.
In the following table, basic keymaps are listed.

| Keymap name     | Description                                       | Load hook                |
|:---------------:|:--------------------------------------------------|:------------------------:|
| `emacs`         | (Emacs editing mode) Base keymap                  | `hook:keymap_emacs_load` |
| `vi_imap`       | (Vim editing mode) Base keymap (Insert mode)      | `hook:keymap_vi_load`    |
| `vi_nmap`       | (Vim editing mode) Normal mode keymap             | `hook:keymap_vi_load`    |
| `vi_omap`       | (Vim editing mode) Operator-pending mode keymap   | `hook:keymap_vi_load`    |
| `vi_xmap`       | (Vim editing mode) Visual mode keymap             | `hook:keymap_vi_load`    |
| `vi_smap`       | (Vim editing mode) Select mode keymap             | `hook:keymap_vi_load`    |
| `vi_cmap`       | (Vim editing mode) Command-line mode keymap       | `hook:keymap_vi_load`    |
| `vi_digraph`    | (Vim editing mode) Keymap for digraph input       | `hook:keymap_vi_load`    |
| `safe`          | Base keymap for emergency                         |                          |
| `isearch`       | Keymap for incremental search                     |                          |
| `nsearch`       | Keymap for non-incremental search                 |                          |
| `read`          | Keymap for `read -e` implemented by `ble.sh`      |                          |
| `lastarg`       | Keymap for `insert-last-argument`                 |                          |
| `auto_complete` | Keymap for `auto-complete`                        | `hook:complete_load`     |
| `menu_complete` | Keymap for `menu-complete`                        | `hook:complete_load`     |
| `dabbrev`       | Keymap for `dabbrev` expansion                    | `hook:complete_load`     |

The load of the keymaps for which load hooks are specified are delayed.
The modifications to such a keymap (by `ble-bind` in the next section)
are also automatically delayed.
(In `ble-0.3` and before, the delayed modification is not supported. Any modification causes the initialization of keymaps.)
The modifications to keymaps can be either made directly or made through load hooks.

```bash
# Example 1: Bind directly

ble-bind -m vi_imap -f 'C-^' 'bell'
ble-bind -m vi_omap -f 'a' 'vi-command/text-object-outer'


# Example 2: Bind through load hook

# Prepare a shell function to configure Vim editing mode
function my-keymap-settings-for-vim-mode {
  ble-bind -m vi_imap -f 'C-^' 'bell'
  ble-bind -m vi_omap -f 'a' 'vi-command/text-object-outer'
}

# Register the function to the hook "keymap_vi_load"
blehook/eval-after-load keymap_vi my-keymap-settings-for-vim-mode
# ble-0.3 or before
# ble/array#push _ble_keymap_vi_load_hook my-keymap-settings-for-vim-mode
```

The following special <i>kspecs</i>, which are generated for special situations, are also available.

| <i>keyname</i>                   | Situation in which the key is triggered              |
|:--------------------------------:|:-----------------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>       | When ble.sh received a unbounded character input     |
| <kbd>\_\_default\_\_</kbd>       | When ble.sh received a unbounded key/character input |
| <kbd>\_\_batch\_char\_\_</kbd>   | When ble.sh received many unbounded character inputs |
| <kbd>\_\_before_widget\_\_</kbd> | Before a widget is called for the keymap             |
| <kbd>\_\_after_widget\_\_</kbd>  | After a widget is called for the keymap              |
| <kbd>\_\_attach\_\_</kbd>        | When the keymap becomes the base keymap              |
| <kbd>\_\_detach\_\_</kbd>        | When the keymap becomes not the base keymap          |

Note that when unbounded character is processed by <kbd>\_\_defchar\_\_</kbd>,
<kbd>\_\_default\_\_</kbd> will not be triggered by that character.
<kbd>\_\_before_widget\_\_</kbd> and <kbd>\_\_after_widget\_\_</kbd> will not be
generated before/after the widgets invoked through
<kbd>\_\_before_widget\_\_</kbd> and <kbd>\_\_after_widget\_\_</kbd>.

## 3.4 Function `ble-bind`<sup><a id="fn-ble-bind" href="#user-content-fn-ble-bind">†</a></sup>

### 3.4.1 Bind key sequences to widgets

```bash
ble-bind [-m KEYMAP] -f KSPECS WIDGET
```

The function binds `KSPECS` to `WIDGET`,
i.e., registers the `WIDGET` as the widget to be called when the <i>kspecs</i> `KSPECS` is received.
`KEYMAP` specifies a keymap in which the binding is registered.
If `KEYMAP` is omitted, the base keymap for the current editing mode will be used.

### 3.4.2 Bind key sequences to user-defined editing functions

```bash
ble-bind [-m KEYMAP] -x KSPECS SHELL-COMMAND

# Use the following form for ble-0.2 and before
ble-bind [-m KEYMAP] -xf KSPECS SHELL-COMMAND   # ble-0.2
```

This binds `KSPECS` to a user-defined editing function `SHELL-COMMAND`.
The user-defined editing function can be implemented just in the same way for Bash's  `bash -x 'kseq: SHELL-COMMAND'`.
`ble.sh` sets the current editing string to `READLINE_LINE`
and the current cursor point (in the character numbers) to `READLINE_POINT`,
before executing `SHELL-COMMAND`.
The current line will be updated using `READLINE_LINE` and `READLINE_POINT`
after the execution of `SHELL-COMMAND`

### 3.4.3 Bind key sequences to commands

```bash
ble-bind [-m KEYMAP] -c KSPECS SHELL-COMMAND

# Use the following form for ble-0.2 and before
ble-bind [-m KEYMAP] -cf KSPECS SHELL-COMMAND   # ble-0.2
```

This binds `KSPECS` to an external command `SHELL-COMMAND`.
The editing is temporarily stopped, and `SHELL-COMMAND` is executed.
After the execution, the editing is resumed with the original state.

### 3.4.4 Bind key sequences to keyboard macros (v0.3)

```bash
# ble-0.3 and later
ble-bind [-m KEYMAP] -s KSPECS KEYSEQ
```

This binds `KSPECS` to a keyboard macro `KEYSEQ`
specified with the form used in the `keyseq` for the Bash builtin `bind`.

### 3.4.5 Removing binding

```bash
ble-bind [-m KEYMAP] [-fxc] KSPECS ''
ble-bind [-m KEYMAP] [-fxc] KSPECS -
```

When an empty string or `-` is specified as a widget or a command, the binding is removed.
Regardless of the specified type of the binding `-f`, `-x` and `-c`,
any type of the existing binding is removed.

### 3.4.6 Set timeouts

```bash
# Set timeout
ble-bind [-m KEYMAP] -T KSPECS TIMEOUT

# Remove timeout
ble-bind [-m KEYMAP] -T KSPECS ''
```

This sets a timeout for the specified `KSPECS`.
When `ble.sh` receives the sequence `KSPECS` for which a timeout is set
and the binding is not complete nor uniquely determined,
if there is no subsequent inputs within the timeout,
`KSPECS` are processed without waiting the succeeding inputs.

### 3.4.7 Register CSI sequences of keys

This setting is used when the character sequences are decoded into the key sequences.

```bash
ble-bind --csi Ft KSPEC
ble-bind --csi Ps~ KSPEC
```

`Ft` or `Ps~` specifies a string which will be received after <kbd>CSI</kbd>.
`Ft` is a <i>Ft</i> character (in the range `@`...`~`).
`Ps~` is a integer parameter <i>Ps</i> followed by a tilde `~`.
The specified CSI sequence and its variants with Function-key modifications are
bound to `KSPEC` and its variants with modifiers, respectively.

``` bash
# Example
ble-bind --csi A up
ble-bind --csi '11~' f1
```

### 3.4.8 Register byte sequences for keys

This setting is used when the character sequences are decoded into the key sequences.

```bash
ble-bind -k KSPECS KSPEC
```

This makes the character sequence `KSPECS` be decoded to a key `KSPEC`.

```bash
# Example
ble-bind -k 'ESC O A' up
```

### 3.4.9 Set the cursor state for the keymap<sup><a id="sec-bind-cursor" href="#user-content-sec-bind-cursor">†</a></sup>

This provides the configuration of the cursor state (shape and blinking state) used when the keymap is active.

```bash
ble-bind -m KEYMAP --cursor CODE
```

`CODE` is a <kbd>DECSCUSR</kbd> code.
An empty value means that the cursor shape is inherited from the caller keymap.

The terminal needs to support the terminal control function
<kbd>DECSCUSR</kbd>.  `ble.sh` references the terminfo entry of `Ss`.  If your
terminal actually supports <kbd>DECSCR</kbd> yet the terminal entry `Ss` is not
specified in `terminfo`, you can directly override the terminal database of
`ble.sh` as

```bash
# Example: in blerc

_ble_term_Ss=$'\e[@1 q'
```

The value `0` means the default cursor style of the terminal. When a terminal
multiplexer is used, the default cursor style of the terminal multiplexer (if
any) and the outer terminal needs to be consistent.  For example, `tmux`
manages its own default cursor style, which can be different from that of the
outer terminal.  The default cursor style of `tmux` is blinking block `1` the
same as the VT terminals.  From `tmux-3.4`, the default cursor style can be
changed through the tmux option `cursor-style`:

```sh
# in ~/.tmux.conf (requires tmux >= 3.4)

# Example
set -g cursor-style blinking-block     # when 1 is the default of the outer terminal
set -g cursor-style block              # when 2 is the default of the outer terminal
set -g cursor-style blinking-underline # when 3 is the default of the outer terminal
set -g cursor-style underline          # when 4 is the default of the outer terminal
set -g cursor-style blinking-bar       # when 5 is the default of the outer terminal
set -g cursor-style bar                # when 6 is the default of the outer terminal
```

Note that the option `cursor-style` is added in `tmux-3.3`, but there is a bug
that the default cursor style is not applied to the new window.  To make it
work, `tmux-3.4` is at least needed.  Also, `set -g cursor-style default` does
not work to send <kbd>DECSCUSR(0)</kbd> for the default of the outer terminal.
GNU screen does not manage its own cursor style, so there is no problem with
GNU screen.


### 3.4.10 Show current bindings

```bash
ble-bind [-m KEYMAP]... -P        # ble-0.3 and later
ble-bind [-m KEYMAP]... --print   # ble-0.3 and later

# Use the following form for ble-0.2 and before
ble-bind -d   # ble-0.2 and before
```

This prints the list of bindings currently registered to the keymaps specified by `-m KEYMAP`.
When no `KEYMAP` is specified, it prints the bindings for all the keymaps currently loaded.

### 3.4.11 Dump current bindings with the internal format

```bash
ble-bind [-m KEYMAP]... -D
ble-bind [-m KEYMAP]... --dump   # ble-0.3 and later
```

When `-D` is used instead of `-P`, it prints the current bindings in the internal format.
When keymaps is specified, the data for the keymaps is output.
When no keymaps is specified, all the data currently loaded is output.

### 3.4.12 List available widgets

```bash
ble-bind -L
ble-bind --list-widgets     # ble-0.3 and later

# Use the following form for ble-0.2 and before
ble-bind -L
ble-bind --list-functions   # ble-0.2 and before
```

This prints the list of the names of the currently available widgets.

## 3.5 Reception and interpretation of `ESC`<sup><a id="sec-esc-reception" href="#user-content-sec-esc-reception">†</a></sup>

When ble.sh received <kbd>ESC</kbd>,
the <kbd>ESC</kbd> is regarded as "isolated ESC"
if the next byte is not arrived within the timeout, or otherwise
it is regarded as "modifier ESC".

The modifier <kbd>ESC</kbd> is always treated as the Meta modifier to the next key, i.e., <kbd>M-</kbd>.
The treatment of the isolated <kbd>ESC</kbd> is
determined by the bleopt setting `decode_isolated_esc` described later.

The effective timeout is the accumulation of timeouts
in each step of the route from the terminal to the shell.
The possible timeouts include the timeouts of pseudo-terminal handler, terminal multiplexer, and GNU Readline.
The setting of each timeout is described in the subsequent sections.
If you want to distinguish the direct key input of <kbd>ESC</kbd> or <kbd>C-[</kbd>
from <kbd>ESC</kbd> generated by the Meta key, the timeout should be as short as possible but not zero.

### 3.5.1 Timeout of pseudo terminal handler (`stty`)

The command `stty` can be used to configure the timeout of pseudo-terminal handler.
Normally the timeout is `0` by default, so the special setting is not needed.
The timeout can be changed by the following command. The unit is 1/10 second.

```bash
# Example: in ~/.bashrc or ~/.blerc

stty time 0
```

### 3.5.2 Timeout of GNU Readline (`bind`)

In Bash 4.3 and later, a readline variable `keyseq-timeout` is available for setting the timeout of Readline.
To configure in `~/.bashrc`, the builtin command `bind` can be used as follows. The unit is millisecond.

```bash
# Example: in ~/.bashrc or ~/.blerc

bind 'set keyseq-timeout 1'
```

### 3.5.3 Timeout of the terminal multiplexer GNU Screen (`~/.screenrc`)<sup><a id="sec-timeout-screen" href="#user-content-sec-timeout-screen">†</a></sup>

When the terminal multiplexer GNU Screen (`screen`) is in use,
the timeout of `screen` should also be configured properly.
The timeout can be specified in `~/.screenrc` as follows. The unit is millisecond.


```sh
# Example: in ~/.screenrc

maptimeout 1
```

Note that the timeout is disabled when there are GNU Screen's bindings
for the sequence starting from <kbd>ESC</kbd> with Screen's command `bindkey -t`.
In this case `screen` always wait the subsequent byte without timeouts,
so `ble.sh` receives <kbd>ESC</kbd> always accompanied by the next byte.
If you want to distinguish "isolated <kbd>ESC</kbd>" from "modifier <kbd>ESC</kbd>",
please avoid to use Screen's command `bindkey -t` for the key sequences starting from <kbd>ESC</kbd>.

### 3.5.4 Timeout of the terminal multiplexer `tmux` (`~/.tmux.conf`)<sup><a id="sec-timeout-tmux" href="#user-content-sec-timeout-tmux">†</a></sup>

When the terminal multiplexer `tmux` is in use,
the timeout should be configured as well.
The following setting can be added in `~/.tmux.conf`. The unit is millisecond.


```sh
# Example: in ~/.tmux.conf

set -sg escape-time 1
```

### 3.5.5 Bleopt `decode_isolated_esc` (v0.2)<sup><a id="bleopt-decode_isolated_esc" href="#user-content-bleopt-decode_isolated_esc">†</a></sup>

```bash
# default
bleopt decode_isolated_esc=auto
```

When the value is `esc`,
an isolated <kbd>ESC</kbd> is treated as <kbd>C-[</kbd>.
When the value is `meta`,
an isolated <kbd>ESC</kbd> is treated as the Meta modifier to the next key.
When the value is `auto`,
an isolated <kbd>ESC</kbd> is treated as <kbd>C-[</kbd>
if there are no pending key inputs waiting the next key and also the current keymap has a binding for <kbd>C-[</kbd>.
Otherwise the isolated <kbd>ESC</kbd> is treated as the Meta modifier.

If your keyboard does not have the Meta modifier key or
you want to input Meta modifier by pressing <kbd>ESC</kbd> by hand, the setting `meta` is useful.
If you want to distinguish the Meta modifier by the Meta key and directly input <kbd>ESC</kbd> or <kbd>C-[</kbd>,
the setting `esc` or `auto` is useful.

## 3.6 Settings for `modifyOtherKeys`<sup><a id="sec-modifyOtherKeys" href="#user-content-sec-modifyOtherKeys">†</a></sup>

`ble.sh` uses the terminal feature `modifyOtherKeys`
to distinguish various key board inputs by users.
When the terminal supports this feature, `modifyOtherKeys` have three states.
The state `0` is the normal state in which the key inputs are sent to the terminal with the simplest modifications.
The state `1` is the one in which the escape sequence of normal character keys are modified by modifier keys
to allow terminal applications distinguish them.
The state `2` allows every inputs including <kbd>RET</kbd> key and <kbd>TAB</kbd> key
have distinguishable escape sequences with modifications by modifier keys.
`ble.sh` sends control sequences to attempt to change the terminal's `modifyOtherKeys` state.
The control sequences <kbd>CSI > 4 m</kbd>, <kbd>CSI > 4 ; 1 m</kbd> and <kbd>CSI > 4 ; 2 m</kbd>
are sent to turn the state to `0`, `1` and `2`, respectively.

To enable `modifyOtherKeys` in `tmux`, the following setting should be added to `~/.tmux.conf`.
To apply the new setting, all the existing sessions might need to be terminated before creating a new session.

```bash
# ~/.tmux.conf

set -g extended-keys on
```

The following options can be used to configure the `modifyOtherKeys` state
when `ble.sh` is waiting user inputs and when it is in another states.

### 3.6.1 Bleopt `term_modifyOtherKeys_internal` (Empty/Enumerate) (v0.3)<sup><a id="bleopt-term_modifyOtherKeys_internal" href="#user-content-bleopt-term_modifyOtherKeys_internal">†</a></sup>

```bash
# default
bleopt term_modifyOtherKeys_internal=auto
```

This setting controls how the terminal's `modifyOtherKeys` is updated
on entering the mode in which `ble.sh` waits the user inputs.
When the value is `0`, `1` or `2`, the state will be changed to the corresponding states, respectively.
When the value is `auto`, the terminal's <kbd>DA2</kbd> response doesn't start with `1;`, the state will be changed to `2`.
If the terminal's <kbd>DA2</kbd> response starts with `1;`,
the terminal is possibly `libvte` which have bugs in parsing control sequences,
so no control sequences are sent for `modifyOtherKeys`.
When other values are set, no control sequences are sent.

### 3.6.2 Bleopt `term_modifyOtherKeys_external` (Empty/Enumerate) (v0.3)<sup><a id="bleopt-term_modifyOtherKeys_external" href="#user-content-bleopt-term_modifyOtherKeys_external">†</a></sup>

```bash
# default
bleopt term_modifyOtherKeys_external=auto
```

This setting controls how the terminal's `modifyOtherKeys` is updated
when exiting the mode in which `ble.sh` waits the user inputs.
When the value is `0`, `1` or `2`, the state will be changed to the corresponding states, respectively.
When the value is `auto`, just like the case of `term_modifyOtherKeys_internal`
the state will be changed to `1` when the terminal's <kbd>DA2</kbd> response doesn't start with `1;`.
When other values are set, no control sequences are sent.

### 3.6.3 Bleopt `term_modifyOtherKeys_passthrough_kitty_protocol` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-term_modifyOtherKeys_passthrough_kitty_protocol" href="#user-content-bleopt-term_modifyOtherKeys_passthrough_kitty_protocol">†</a></sup>

```bash
# default
bleopt term_modifyOtherKeys_passthrough_kitty_protocol=
```

This setting controls whether the kitty-keyboard-protocol sequences should pass-through the terminal multiplexers when the outermost terminal is kitty.
When this option has a non-empty string, the pass-through kitty protocol sequences are enabled.

* This is intended to be used with tmux 3.4+.
  This works with tmux-3.3a and below as far as the user does not enable <kbd>CapsLock</kbd> or <kbd>NumLock</kbd>.
  Note that this might cause problems of keyboard inputs after detaching from tmux;
  You might lose the control of the terminal applications that do not support extended keys outside the terminal multiplexers.

* This will cause the same problems when used with multiple windows in GNU screen.
  You will lose the control of the terminal applications without the support for extended keys
  when there are more than one ble.sh session or when there is at least one foreground ble.sh session in GNU screen.

### 3.6.4 Settings for terminals without `modifyOtherKeys` feature<a id="sec-modifyOtherKeys-manual" href="#user-content-sec-modifyOtherKeys-manual">†</a></sup>

`ble.sh` can be used without problems even if your terminal does not support `modifyOtherKeys`.

However, there will be restrictions of the terminal that a special key combination,
such as <kbd>C-1</kbd>, <kbd>C-S-a</kbd>, <kbd>S-TAB</kbd> and <kbd>C-RET</kbd>,
cannot be sent from the terminal.
If the terminal allows the configuration of escape sequences for each key combination,
please configure so that the key combination sends an escape sequence of the form
<kbd>ESC [ <i>code</i> ; <i>mod</i> u</kbd>,
where <i>code</i> is the integer that represents Unicode of the character in decimal number,
and <i>mod</i> is "1 + (the sum of the values of modifiers)" in decimal numbers.
The value of each modifier is summarized below.

| Modifier      | Value    |
|:-------------:|:--------:|
| <kbd>S-</kbd> | 1        |
| <kbd>M-</kbd> | 2        |
| <kbd>C-</kbd> | 4        |
| <kbd>s-</kbd> | 8        |
| <kbd>H-</kbd> | 16       |
| <kbd>A-</kbd> | 32       |

Here are examples of escape sequences.

| Key combination    | Escape sequence            | Key combination  | Escape sequence              |
|:------------------:|:--------------------------:|:----------------:|:----------------------------:|
| <kbd>S-RET</kbd>   | <kbd>ESC [ 1 3 ; 2 u</kbd> | <kbd>C-0</kbd>   | <kbd>ESC [ 4 8 ; 5 u</kbd>   |
| <kbd>C-RET</kbd>   | <kbd>ESC [ 1 3 ; 5 u</kbd> | <kbd>C-1</kbd>   | <kbd>ESC [ 4 9 ; 5 u</kbd>   |
| <kbd>C-S-RET</kbd> | <kbd>ESC [ 1 3 ; 6 u</kbd> | <kbd>C-2</kbd>   | <kbd>ESC [ 5 0 ; 5 u</kbd>   |
| <kbd>S-TAB</kbd>   | <kbd>ESC [ 9 ; 2 u</kbd>   | <kbd>C-3</kbd>   | <kbd>ESC [ 5 1 ; 5 u</kbd>   |
| <kbd>C-TAB</kbd>   | <kbd>ESC [ 9 ; 5 u</kbd>   | <kbd>C-4</kbd>   | <kbd>ESC [ 5 2 ; 5 u</kbd>   |
| <kbd>C-S-TAB</kbd> | <kbd>ESC [ 9 ; 6 u</kbd>   | <kbd>C-5</kbd>   | <kbd>ESC [ 5 3 ; 5 u</kbd>   |
| <kbd>S-SP</kbd>    | <kbd>ESC [ 3 2 ; 2 u</kbd> | <kbd>C-6</kbd>   | <kbd>ESC [ 5 4 ; 5 u</kbd>   |
| <kbd>C-S-SP</kbd>  | <kbd>ESC [ 3 2 ; 6 u</kbd> | <kbd>C-7</kbd>   | <kbd>ESC [ 5 5 ; 5 u</kbd>   |
| <kbd>S-BS</kbd>    | <kbd>ESC [ 8 ; 2 u</kbd>   | <kbd>C-8</kbd>   | <kbd>ESC [ 5 6 ; 5 u</kbd>   |
| <kbd>C-S-BS</kbd>  | <kbd>ESC [ 8 ; 6 u</kbd>   | <kbd>C-9</kbd>   | <kbd>ESC [ 5 7 ; 5 u</kbd>   |
| <kbd>C-S-a</kbd>   | <kbd>ESC [ 9 7 ; 6 u</kbd> | <kbd>C-S-z</kbd> | <kbd>ESC [ 1 2 2 ; 6 u</kbd> |

Most terminals support the following function-key modification by default, but, in case not, these can also be configured.
The sequences of <kbd>insert</kbd>, <kbd>delete</kbd>, and <kbd>prior</kbd> depend on the terminal type, xterm-like one or vt100-like one.
Modern terminals are basically xterm-like.

| Key combination                  | Escape sequence          | Key combination     | Escape sequence          | Key combination       | Escape sequence          |
|:--------------------------------:|:------------------------:|:-------------------:|:------------------------:|-----------------------|--------------------------|
| <kbd>S-up</kbd>                  | <kbd>ESC [ 1 ; 2 A</kbd> | <kbd>C-up</kbd>     | <kbd>ESC [ 1 ; 5 A</kbd> | <kbd>C-S-up</kbd>     | <kbd>ESC [ 1 ; 6 A</kbd> |
| <kbd>S-down</kbd>                | <kbd>ESC [ 1 ; 2 B</kbd> | <kbd>C-down</kbd>   | <kbd>ESC [ 1 ; 5 B</kbd> | <kbd>C-S-down</kbd>   | <kbd>ESC [ 1 ; 6 B</kbd> |
| <kbd>S-right</kbd>               | <kbd>ESC [ 1 ; 2 C</kbd> | <kbd>C-right</kbd>  | <kbd>ESC [ 1 ; 5 C</kbd> | <kbd>C-S-right</kbd>  | <kbd>ESC [ 1 ; 6 C</kbd> |
| <kbd>S-left</kbd>                | <kbd>ESC [ 1 ; 2 D</kbd> | <kbd>C-left</kbd>   | <kbd>ESC [ 1 ; 5 D</kbd> | <kbd>C-S-left</kbd>   | <kbd>ESC [ 1 ; 6 D</kbd> |
| <kbd>S-home</kbd>                | <kbd>ESC [ 1 ; 2 H</kbd> | <kbd>C-home</kbd>   | <kbd>ESC [ 1 ; 5 H</kbd> | <kbd>C-S-home</kbd>   | <kbd>ESC [ 1 ; 6 H</kbd> |
| <kbd>S-end</kbd>                 | <kbd>ESC [ 1 ; 2 F</kbd> | <kbd>C-end</kbd>    | <kbd>ESC [ 1 ; 5 F</kbd> | <kbd>C-S-end</kbd>    | <kbd>ESC [ 1 ; 6 F</kbd> |
| <kbd>S-insert</kbd> (xterm-like) | <kbd>ESC [ 2 ; 2 ~</kbd> | <kbd>C-insert</kbd> | <kbd>ESC [ 2 ; 5 ~</kbd> | <kbd>C-S-insert</kbd> | <kbd>ESC [ 2 ; 6 ~</kbd> |
| <kbd>S-delete</kbd> (xterm-like) | <kbd>ESC [ 3 ; 2 ~</kbd> | <kbd>C-delete</kbd> | <kbd>ESC [ 3 ; 5 ~</kbd> | <kbd>C-S-delete</kbd> | <kbd>ESC [ 3 ; 6 ~</kbd> |
| <kbd>S-prior</kbd>  (xterm-like) | <kbd>ESC [ 5 ; 2 ~</kbd> | <kbd>C-prior</kbd>  | <kbd>ESC [ 5 ; 5 ~</kbd> | <kbd>C-S-prior</kbd>  | <kbd>ESC [ 5 ; 6 ~</kbd> |
| <kbd>S-insert</kbd> (vt100-like) | <kbd>ESC [ 1 ; 2 ~</kbd> | <kbd>C-insert</kbd> | <kbd>ESC [ 1 ; 5 ~</kbd> | <kbd>C-S-insert</kbd> | <kbd>ESC [ 1 ; 6 ~</kbd> |
| <kbd>S-delete</kbd> (vt100-like) | <kbd>ESC [ 4 ; 2 ~</kbd> | <kbd>C-delete</kbd> | <kbd>ESC [ 4 ; 5 ~</kbd> | <kbd>C-S-delete</kbd> | <kbd>ESC [ 4 ; 6 ~</kbd> |
| <kbd>S-prior</kbd>  (vt100-like) | <kbd>ESC [ 3 ; 2 ~</kbd> | <kbd>C-prior</kbd>  | <kbd>ESC [ 3 ; 5 ~</kbd> | <kbd>C-S-prior</kbd>  | <kbd>ESC [ 3 ; 6 ~</kbd> |
| <kbd>S-next</kbd>                | <kbd>ESC [ 6 ; 2 ~</kbd> | <kbd>C-next</kbd>   | <kbd>ESC [ 6 ; 5 ~</kbd> | <kbd>C-S-next</kbd>   | <kbd>ESC [ 6 ; 6 ~</kbd> |

## 3.7 Input settings

### 3.7.1 Bleopt `decode_abort_char` (Integer) (v0.3)<sup><a id="bleopt-decode_abort_char" href="#user-content-bleopt-decode_abort_char">†</a></sup>

```bash
# default
bleopt decode_abort_char=28
```

This setting specifies a byte code which can be used to cancel the processing of the massive inputs.
The default value is `28` which corresponds to <kbd>C-\\</kbd>

### 3.7.2 Bleopt `decode_error_char_abell` (Empty/Non-empty)<sup><a id="bleopt-decode_error_char_abell" href="#user-content-bleopt-decode_error_char_abell">†</a></sup>

```bash
# default
bleopt decode_error_char_abell=     # ble-0.2 and later
bleopt error_char_abell=            # ble-0.1
```

When this setting has a non-empty value,
the audible bell is used to notify the reception of incorrectly encoded characters.
Specifically it sends a control character <kbd>BEL</kbd>.

### 3.7.3 Bleopt `decode_error_char_vbell` (Empty/Non-empty)<sup><a id="bleopt-decode_error_char_vbell" href="#user-content-bleopt-decode_error_char_vbell">†</a></sup>

```bash
# default
bleopt decode_error_char_vbell=1    # ble-0.2 and later
bleopt error_char_vbell=1           # ble-0.1
```

When this setting has a non-empty value,
a visual bell is used to notify the reception of incorrectly encoded characters.

### 3.7.4 Bleopt `decode_error_char_discard` (Empty/Non-empty)<sup><a id="bleopt-decode_error_char_discard" href="#user-content-bleopt-decode_error_char_discard">†</a></sup>

```bash
# default
bleopt decode_error_char_discard=   # ble-0.2 and later
bleopt error_char_discard=          # ble-0.1
```

When this setting has a non-empty value,
incorrectly encoded characters are removed from the character sequences.
When this setting has the empty value,
the incorrectly encoded characters are passed to the subsequent processes by ignoring the error.

### 3.7.5 Bleopt `decode_error_cseq_abell` (Empty/Non-empty) (v0.3)<sup><a id="bleopt-decode_error_cseq_abell" href="#user-content-bleopt-decode_error_cseq_abell">†</a></sup>

```bash
# default
bleopt decode_error_cseq_abell=
```

When this has a non-empty value,
unrecognized CSI sequences trigger the audible bell.

### 3.7.6 Bleopt `decode_error_cseq_vbell` (Empty/Non-empty) (v0.3)<sup><a id="bleopt-decode_error_cseq_vbell" href="#user-content-bleopt-decode_error_cseq_vbell">†</a></sup>

```bash
# default
bleopt decode_error_cseq_vbell=1
```

When this has a non-empty value,
unrecognized CSI sequences trigger the visual bell.

### 3.7.7 Bleopt `decode_error_cseq_discard` (Empty/Non-empty) (v0.3)<sup><a id="bleopt-decode_error_cseq_discard" href="#user-content-bleopt-decode_error_cseq_discard">†</a></sup>

```bash
# default
bleopt decode_error_cseq_discard=
```

When this has a non-empty value,
the entire unrecognized CSI sequences is ignored.
When this has the empty value,
the bytes consisting the CSI sequences are processed separately.

### 3.7.8 Bleopt `decode_error_kseq_abell` (Empty/Non-empty)<sup><a id="bleopt-decode_error_kseq_abell" href="#user-content-bleopt-decode_error_kseq_abell">†</a></sup>

```bash
# default
bleopt decode_error_kseq_abell=1    # ble-0.2 and later
bleopt error_kseq_abell=1           # ble-0.1
```

When this has a non-empty value,
the audible bell is used to notify that there are no binding corresponding to the received key sequences.


### 3.7.9 Bleopt `decode_error_kseq_vbell` (Empty/Non-empty)<sup><a id="bleopt-decode_error_kseq_vbell" href="#user-content-bleopt-decode_error_kseq_vbell">†</a></sup>

```bash
# default
bleopt decode_error_kseq_vbell=1    # ble-0.2 and later
bleopt error_kseq_vbell=1           # ble-0.1
```

When this has a non-empty value,
the visual bell is used to notify that there are no binding corresponding to the received key sequences.

### 3.7.10 Bleopt `decode_error_kseq_discard` (Empty/Non-empty)<sup><a id="bleopt-decode_error_kseq_discard" href="#user-content-bleopt-decode_error_kseq_discard">†</a></sup>

```bash
# default
bleopt decode_error_kseq_discard=1  # ble-0.2 and later
bleopt error_kseq_discard=1         # ble-0.1
```

When this has a non-empty value,
the entire key sequence is discarded if there are no binding corresponding to the received key sequences.
When this has the empty value,
the first key is discarded, and the subsequent keys are used to search the next matching key sequences.

### 3.7.11 Bleopt `decode_macro_limit` (Arithmetic) (v0.4)<sup><a id="bleopt-decode_macro_limit" href="#user-content-bleopt-decode_macro_limit">†</a></sup>

```bash
# default
bleopt decode_macro_limit=1024
```

This variable sets the limit to the count of recursive calls of keyboard macros.

### 3.7.12 Bleopt `default_keymap`<sup><a id="bleopt-default_keymap" href="#user-content-bleopt-default_keymap">†</a></sup>

```bash
# default
bleopt default_keymap=auto
```

This setting controls the default editing mode.
The value `auto` means that the editing mode follows the Bash's editing mode.
When Bash is in Emacs editing mode (`set -o emacs`, default), Emacs editing mode of `ble.sh` is enabled.
When Bash is in Vi editing mode (`set -o vi`), Vim editing mode of `ble.sh` is enabled.
When the value `emacs` is set, Emacs editing mode of `ble.sh` is always used regardless of the state of Bash's editing mode.
When the value `vi` is set, Vim editing mode of `ble.sh` is always used.

### 3.7.13 Bleopt `term_bracketed_paste_mode` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-term_bracketed_paste_mode" href="#user-content-bleopt-term_bracketed_paste_mode">†</a></sup>

```bash
# bashrc

# default
bleopt term_bracketed_paste_mode=on
bind 'set enable-bracketed-paste on'
```

When a non-empty value is specified, the terminal's Bracketed Paste Mode (DEC mode 2004) is enabled.
This setting is synchronized with the readline variable `enable-bracketed-paste`.

----
[ [[日本語|説明書-§3-キーバインディング]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| **§3 Bind**
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]
