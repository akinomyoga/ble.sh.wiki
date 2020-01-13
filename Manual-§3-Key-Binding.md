[ [[日本語|説明書-§3-キーバインディング]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| **§3 Bind**
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]

# 3. Key Binding

## 3.1 Key specifier (<i>kspec</i>) / Keyseq specifier (<i>kspecs</i>)

In `ble.sh`, received "byte sequences" are decoded into "character sequences", and then they are decoded into "key sequences".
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
When <i>keyname</i> is a string with more than one character, it represents a special character, a control character or a function key.

The following table shows <i>keyname</i>s for special characters.

| <i>keyname</i>                | Char code | <i>keyname</i>  | Char code |
|:-----------------------------:|:---------:|:---------------:|:---------:|
| <kbd>SP</kbd>                 | 32 (空白) | <kbd>DEL</kbd>  | 127       |

<i>keyname</i>s for C0 control characters are summarized in the following table.
<kbd>HT</kbd> and <kbd>CR</kbd> are treated as aliases of <kbd>TAB</kbd> and <kbd>RET</kbd>, respectively.
These control characters (originally received as characters) are converted to keys <kbd>C-@</kbd>, <kbd>C-a</kbd>...<kbd>C-z</kbd>, <kbd>C-[</kbd>
<kbd>C-\\</kbd>, <kbd>C-]</kbd>, <kbd>C-^</kbd>, <kbd>C-_</kbd> during decoding to key sequences, so normally they cannot appear directly in key sequences.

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

<i>keyname</i>s which represent the modifier keys themself are shown in the following table.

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
| <kbd>paste_begin</kbd>       | Bracketed Paste Mode Begin |
| <kbd>paste_end</kbd>         | Bracketed Paste Mode End   |

<i>keyname</i>s for the special keys internally used in `ble.sh` is shown in the following table.

| <i>keyname</i>                   | Description                                  |
|:--------------------------------:|:---------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>       | (See the section of Keymap)                  |
| <kbd>\_\_default\_\_</kbd>       | (See the section of Keymap)                  |
| <kbd>\_\_batch\_char\_\_</kbd>   | (See the section of Keymap)                  |
| <kbd>\_\_before_widget\_\_</kbd> | (See the section of Keymap)                  |
| <kbd>\_\_after_widget\_\_</kbd>  | (See the section of Keymap)                  |
| <kbd>\_\_attach\_\_</kbd>        | (See the section of Keymap)                  |
| <kbd>\_\_ignore\_\_</kbd>        | (Internal) Already processed. Ignored later  |
| <kbd>\_\_error\_\_</kbd>         | (Internal) Unrecognized CSI sequences        |


Key sequence specifier (<i>kspecs</i>) is a string that represents a sequence of key inputs.
The keyseq specifier contains one or more key specifiers (<i>kspec</i>) separated by spaces.
For example, the <i>kspecs</i> "<kbd>C-x C-r</kbd>" means the inputs of "Control + `x` followed by Control + `r`".

## 3.2 Widget (<i>widget</i>)

In `ble.sh`, every user inputs are eventually handled by executing corresponding <i>widget</i>s.
Each widget has a name and implemented as a shell function `ble/widget/WidgetName` where `WidgetName` is the name of the widget.
Each widget will be explained in related sections.
If you want to design your own widgets, please see also "[[Design widgets|Devel-§-Design-Widgets]]".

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

The load of the keymaps for which load hooks are specified are delayed,
so the modification (by `ble-bind` in the next section) to the keymap
has to be performed through such load hooks.

```bash
# Example

# 1. Prepare a shell function to configure Vim editing mode
function my-keymap-settings-for-vim-mode {
  ble-bind -m vi_imap -f 'C-^' 'bell'
  ble-bind -m vi_omap -f 'a' 'vi-command/text-object'
}

# 2. Register the function to the hook "keymap_vi_load"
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

Note that when unbounded character is processed by <kbd>\_\_defchar\_\_</kbd>,
<kbd>\_\_default\_\_</kbd> will not be triggered by that character.
<kbd>\_\_before_widget\_\_</kbd> and <kbd>\_\_after_widget\_\_</kbd> will not be
generated before/after the widgets invoked through
<kbd>\_\_before_widget\_\_</kbd> and <kbd>\_\_after_widget\_\_</kbd>.

## 3.4 Function `ble-bind`

### 3.4.1 Bind key sequences to widgets

```bash
ble-bind [-m KEYMAP] -f KSPECS WIDGET
```

The function binds `KSPECS` to `WIDGERT`,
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

### 3.4.4 Bind key sequences to keyboard macros

```bash
ble-bind [-m KEYMAP] -s KSPECS KEYSEQ

# 互換性: ble-0.3 以降で利用可能
```

This binds `KSPECS` to a keyboard macro `KEYSEQ`
specified with the form used in the `keyseq` for the Bash buitin `bind`.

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

### 3.4.9 Show current bindings

```bash
ble-bind [-m KEYMAP]... -P        # ≧ ble-0.3
ble-bind [-m KEYMAP]... --print   # ≧ ble-0.3

# Use the following form for ble-0.2 and before
ble-bind -d   # ≦ ble-0.2
```

This prints the list of bindings currently registered to the keymaps specified by `-m KEYMAP`.
When no `KEYMAP` is specified, it prints the bindings for all the keymaps currently loaded.

### 3.4.10 Dump current bindings with the internal format

```bash
ble-bind [-m KEYMAP]... -D
ble-bind [-m KEYMAP]... --dump   # ≧ ble-0.3
```

When `-D` is used instead of `-P`, it prints the current bindings in the internal format.
When keymaps is specified, the data for the keymaps is output.
When no keymaps is specified, all the data currently loaded is output.

### 3.4.11 List available widgets

```bash
ble-bind -L
ble-bind --list-widgets     # ≧ ble-0.3

# 互換性: ble-0.2 以前では以下の形式で確認します
ble-bind -L
ble-bind --list-functions   # ≦ ble-0.2
```

This prints the list of the names of the currently available widgets.

## 3.5 Reception and interpretation of `ESC`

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

### 3.5.3 Time out of the terminal multiplexer GNU Screen (`~/.screenrc`)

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

### 3.5.4 Timeout of the terminal multiplexter `tmux` (`~/.tmux.conf`)

When the terminal multiplexer `tmax` is in use,
the timeout should be configured as well.
The following setting can be added in `~/.tmux.conf`. The unit is millisecond.


```sh
# Example: in ~/.tmux.conf

set -sg escape-time 1
```

### 3.5.5 Bleopt `decode_isolated_esc` (v0.2)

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

## 3.6 Settings for `modifyOtherKeys`

`ble.sh` では様々なキー操作を区別する為に、
端末の `modifyOtherKeys` 機能を操作します。
端末が対応している場合、`modifyOtherKeys` には3つの状態があります。
状態 `0` は通常の状態で、様々なキー入力はそのまま端末から送信されます。
状態 `1` は修飾キーと一緒に通常の文字を入力した時に、
修飾が判別できるように特別なシーケンスとして端末から送信されます。
状態 `2` は <kbd>RET</kbd> キーや <kbd>TAB</kbd> キーも含めて、
全ての入力が修飾の状態を持った特別なシーケンスとして端末から送信されます。
`ble.sh` は端末の `modifyOtherKeys` を変更するために制御シーケンスを端末に送信します。
状態 `0` にする時は <kbd>CSI > 4 m</kbd> を、
状態 `1` にする時は <kbd>CSI > 4 ; 1 m</kbd> を、
状態 `2` にする時は <kbd>CSI > 4 ; 2 m</kbd> を送信します。


以下に説明する設定変数を用いて、`ble.sh` がキー入力を待つ時の `modifyOtherKeys` の状態と、
それ以外 (コマンド実行時など) の `modifyOtherKeys` の状態をそれぞれ設定することができます。

### 3.6.1 Bleopt `term_modifyOtherKeys_internal` (v0.3)

```bash
# default
bleopt term_modifyOtherKeys_internal=auto
```

`ble.sh` がキー入力を待つ状態に入る時に、端末の `modifyOtherKeys` をどう変更するかを設定します。
この設定変数に `0` または `1` または `2` が設定されている場合、その状態に変更します。
この設定変数に `auto` が設定されている場合、
端末の <kbd>DA2</kbd> 応答が `1;` で始まっている場合を除いて状態 `2` にします。
<kbd>DA2</kbd> 応答が `1;` で始まっている場合は、
制御シーケンスに対応していない `libvte` の可能性があるので状態を変更しません (制御シーケンスは送りません)。
それ以外の値が設定されている場合、状態を変更しません (制御シーケンスは送りません)。

### 3.6.2 Bleopt `term_modifyOtherKeys_external` (v0.3)

```bash
# default
bleopt term_modifyOtherKeys_external=auto
```

コマンド実行時など `ble.sh` 以外がキー入力を受け取る可能性がある状態に入る時に、
端末の `modifyOtherKeys` をどう変更するかを設定します。
この設定変数に `0` または `1` または `2` が設定されている場合、その状態に変更します。
端末の `modifyOtherKeys` をその状態に変更します。
この設定変数に `auto` が設定されている場合、
`term_modifyOtherKeys_internal` と同様に、
端末の <kbd>DA2</kbd> 応答が `1;` で始まっている場合を除いて状態 `1` にします。
それ以外の値が設定されている場合、状態を変更しません (制御シーケンスは送りません)。

### 3.6.3 Settings for terminals without `modifyOtherKeys` feature

`ble.sh` can be used without problems even if your terminal does not support `modifyOtherKeys`.

However, there will be restrictions of the terminal that a special key combination,
such as <kbd>C-1</kbd>, <kbd>C-S-a</kbd>, <kbd>S-TAB</kbd> and <kbd>C-RET</kbd>,
cannot be sent from the terminal.
If the terminal allows the configuration of escape sequences for each key combination,
please configura so that the key combination sends an escape sequence of the form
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

Here is examples of escape sequences.

| Key combination    | Escape sequences           | Key combination    | Escape sequences             |
|:------------------:|:--------------------------:|:------------------:|:----------------------------:|
| <kbd>S-RET</kbd>   | <kbd>ESC [ 1 3 ; 2 u</kbd> | <kbd>C-0</kbd>     | <kbd>ESC [ 4 8 ; 5 u</kbd>   |
| <kbd>C-RET</kbd>   | <kbd>ESC [ 1 3 ; 5 u</kbd> | <kbd>C-1</kbd>     | <kbd>ESC [ 4 9 ; 5 u</kbd>   |
| <kbd>C-S-RET</kbd> | <kbd>ESC [ 1 3 ; 6 u</kbd> | <kbd>C-2</kbd>     | <kbd>ESC [ 5 0 ; 5 u</kbd>   |
| <kbd>S-TAB</kbd>   | <kbd>ESC [ 9 ; 2 u</kbd>   | <kbd>C-3</kbd>     | <kbd>ESC [ 5 1 ; 5 u</kbd>   |
| <kbd>C-TAB</kbd>   | <kbd>ESC [ 9 ; 5 u</kbd>   | <kbd>C-4</kbd>     | <kbd>ESC [ 5 2 ; 5 u</kbd>   |
| <kbd>C-S-TAB</kbd> | <kbd>ESC [ 9 ; 6 u</kbd>   | <kbd>C-5</kbd>     | <kbd>ESC [ 5 3 ; 5 u</kbd>   |
| <kbd>S-SP</kbd>    | <kbd>ESC [ 3 2 ; 2 u</kbd> | <kbd>C-6</kbd>     | <kbd>ESC [ 5 4 ; 5 u</kbd>   |
| <kbd>C-S-SP</kbd>  | <kbd>ESC [ 3 2 ; 6 u</kbd> | <kbd>C-7</kbd>     | <kbd>ESC [ 5 5 ; 5 u</kbd>   |
| <kbd>S-BS</kbd>    | <kbd>ESC [ 8 ; 2 u</kbd>   | <kbd>C-8</kbd>     | <kbd>ESC [ 5 6 ; 5 u</kbd>   |
| <kbd>C-S-BS</kbd>  | <kbd>ESC [ 8 ; 6 u</kbd>   | <kbd>C-9</kbd>     | <kbd>ESC [ 5 7 ; 5 u</kbd>   |
| <kbd>C-S-a</kbd>   | <kbd>ESC [ 9 7 ; 6 u</kbd> | <kbd>C-S-z</kbd>   | <kbd>ESC [ 1 2 2 ; 6 u</kbd> |

## 3.7 Input settings

### 3.7.1 Bleopt `decode_abort_char` (Integer) (v0.3)

```bash
# default
bleopt decode_abort_char=28
```

この変数は大量の入力を処理している時にそれを中断する為に使う入力のバイト値を指定します。
既定で <kbd>C-\\</kbd> に対応する `28` が設定されています。

### 3.7.2 Bleopt `decode_error_char_abell` (空/非空)

```bash
# default
bleopt decode_error_char_abell=     # ble-0.2以降
bleopt error_char_abell=            # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
不正に符号化された文字を受け取った時にベルを鳴らします (<kbd>BEL</kbd> を送信します)。

### 3.7.3 Bleopt `decode_error_char_vbell` (Empty/Non-empty)

```bash
# default
bleopt decode_error_char_vbell=1    # ble-0.2以降
bleopt error_char_vbell=1           # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
不正に符号化された文字を受け取った時にビジュアルベルを表示します。

### 3.7.4 Bleopt `decode_error_char_discard` (Empty/Non-empty)

```bash
# default
bleopt decode_error_char_discard=   # ble-0.2以降
bleopt error_char_discard=          # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
不正に符号化された文字を受信した文字の列から除去します。
空文字列が設定されている場合は、
エラーを無視して復元された文字を続く処理に渡します。

### 3.7.5 Bleopt `decode_error_cseq_abell` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt decode_error_cseq_abell=
```

この設定変数に非空文字列が設定されている場合、
認識できない CSI シーケンスを受け取った時にベルを鳴らします (<kbd>BEL</kbd> を送信します)。

### 3.7.6 Bleopt `decode_error_cseq_vbell` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt decode_error_cseq_vbell=1
```

この設定変数に非空文字列が設定されている場合、
認識できない CSI シーケンスを受け取った時にビジュアルベルを表示します。

### 3.7.7 Bleopt `decode_error_cseq_discard` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt decode_error_cseq_discard=
```

この設定変数に非空文字列が設定されている場合、
認識できない CSI シーケンスを無視します。
空文字列が設定されている場合は、
改めて CSI シーケンスを構成する一つ一つの文字を解釈します。

### 3.7.8 Bleopt `decode_error_kseq_abell` (Empty/Non-empty)

```bash
# default
bleopt decode_error_kseq_abell=1    # ble-0.2以降
bleopt error_kseq_abell=1           # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
受信したキー列に対応する束縛が存在しない時にベルを鳴らします (<kbd>BEL</kbd> を送信します)。


### 3.7.9 Bleopt `decode_error_kseq_vbell` (Empty/Non-empty)

```bash
# default
bleopt decode_error_kseq_vbell=1    # ble-0.2以降
bleopt error_kseq_vbell=1           # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
受信したキー列に対応する束縛が存在しない時にビジュアルベルを表示します。

### 3.7.10 Bleopt `decode_error_kseq_discard` (Empty/Non-empty)

```bash
# default
bleopt decode_error_kseq_discard=1  # ble-0.2以降
bleopt error_kseq_discard=1         # ble-0.1
```

この設定変数に非空文字列が設定されている場合、
受信したキー列に対応する束縛が存在しない時にそれまで読み取った全てのキーを廃棄します。
空文字列が設定されている場合は、
最初のキーだけを除去して2つ目以降のキーから再解釈します。

### 3.7.11 Bleopt `default_keymap`

```bash
# default
bleopt default_keymap=auto
```

この設定変数は既定の編集モードを設定します。
値 `auto` は、Bash の編集モードに応じて切り替えることを意味します。
Bash が Emacs 編集モード (`set -o emacs` 既定) の時、`ble.sh` の Emacs 編集モードが有効になります。
Bash が Vi 編集モード (`set -o vi`) の時、`ble.sh` の Vim 編集モードが有効になります。
値 `emacs` を指定した時は、Bash の編集モードによらずに、常に `ble.sh` の Emacs 編集モードを使用します。
値 `vi` を指定した時は、常に `ble.sh` の Vim 編集モードを使用します。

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
