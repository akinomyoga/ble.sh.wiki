[ [[日本語|質問と回答]] | **English** ]

## Keybindings

<!-- ###################################################################### -->
<details><summary>⌨ How to bind "simultaneous key combinations" (as in <code>key-chord.el</code> or <code>vim-arpeggio</code>)?</summary>

```bash
# blerc

# Example 1: Bind j&k with timeout of 40 msec
ble-bind -m vi_imap -f 'j k' 'vi_imap/normal-mode'
ble-bind -m vi_imap -f 'k j' 'vi_imap/normal-mode'
ble-bind -m vi_imap -T j 40
ble-bind -m vi_imap -T k 40

# Example 2: Use library "vim-arpeggio.sh"
source "$_ble_base/lib/vim-arpeggio.sh"
bleopt vim_arpeggio_timeoutlen=40
ble/lib/vim-arpeggio.sh/bind -m vi_imap -f jk vi_imap/normal-mode
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/31)
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to edit a command line in vim (like <code>v</code> in default Bash <code>vi-command</code> map)?</summary>

```bash
# blerc

# Example 1: Bind "C-x C-v" for Emacs mode
VISUAL='vim -X'
ble-bind -m emacs -f 'C-x C-v' 'edit-and-execute-command'

# Example 2: Bind "C-x C-v" for Vim mode
VISUAL='vim -X'
ble-bind -m vi_imap -f 'C-x C-v' 'edit-and-execute-command'
ble-bind -m vi_nmap -f 'C-x C-v' 'vi-command/edit-and-execute-command'
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/31#issuecomment-550660964)
</details>

<!-- ###################################################################### -->
<details><summary>⌨ <kbd>M-right</kbd> does not work in my terminal.</summary>

This is related to your setting of the Meta key in the terminal.
There are historically two different roles for Meta key in terminals:
- **Meta character**: One is to send a meta character (such as alphabets with accents, etc. depending on your settings of language, e.g., Á with "Meta + A"),
- **Meta modifier**: The other is to send an escape sequence which represents a modifier "Meta" (<kbd>M-</kbd> in Emacs notation).

Depending on your terminal and the preferred behavior, the appropriate
setting could vary.  Below is the setting for iTerm2:

- **Option 1 (Always Meta modifier)**: If you want to always send
  <kbd>M-something</kbd> with all the keys combined with Meta key, you
  can select "`Esc+`" for "Left/Right ⌥ Key" as in the image in
  [this answer](https://apple.stackexchange.com/a/307076).

- **Option 2 (Meta modifier only for function keys)**: This is the
  setting for the case you want to normally send meta characters for
  "Meta + character (such as alphabets/numbers/delimiters)", and only
  send escape sequences for "Meta + function (such as
  left/up/home/pagedown/delete, etc.)".  It seems "Natural Text
  Editing" in iTerm2 does that, so you can try to enable "Natural Text
  Editing".  In this case you need to turn the "Left/Right ⌥ Key"
  settings back to "Normal". If this setting does not work, please use
  the following Option 3.

- **Option 3 (Meta modifier for specified keys)**: If you want to send
  meta characters by default and want to one-by-one specify special
  key combinations that should send meta modifier, you can set a
  escape sequence for each key combination.  Specifically for
  <kbd>M-right</kbd>, you can follow
  [this answer](https://apple.stackexchange.com/a/243384).
  The answer describes the setting to let `Meta + left/right` send
  <kbd>M-b</kbd>/<kbd>M-f</kbd> to terminal applications.  In this
  case please set the "Left/Right ⌥ Key" setting to "Normal" or
  "Meta".

- **Option 4 (Meta character for "Left ⌥" and Meta modifier for "Right ⌥")**:
  You can also assign different roles to "Left/Right ⌥".
  For example, if you want to send meta characters for "Left ⌥" and meta modifiers for "Right ⌥",
  please set "Left ⌥ Key" to be "Meta" and "Right ⌥ Key" to "Esc+".

Links: [A](https://github.com/akinomyoga/ble.sh/issues/33#issuecomment-573400356).
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to use special key combinations such as <kbd>S-RET</kbd>, etc?</summary>

If you use the terminal with the feature called `modifyOtherKeys`, you can use these key combinations by default.
If your terminal doesn't support `modifyOtherKeys` but can be configured to send specified escape sequences,
please set the following escape sequences for the key combinations that you would like to use.

| Key combination    | Escape sequence            | Key combination | Escape sequence            |
|:------------------:|:--------------------------:|:---------------:|:--------------------------:|
| <kbd>S-RET</kbd>   | <kbd>ESC [ 1 3 ; 2 u</kbd> | <kbd>C-0</kbd>  | <kbd>ESC [ 4 8 ; 5 u</kbd> |
| <kbd>C-RET</kbd>   | <kbd>ESC [ 1 3 ; 5 u</kbd> | <kbd>C-1</kbd>  | <kbd>ESC [ 4 9 ; 5 u</kbd> |
| <kbd>C-S-RET</kbd> | <kbd>ESC [ 1 3 ; 6 u</kbd> | <kbd>C-2</kbd>  | <kbd>ESC [ 5 0 ; 5 u</kbd> |
| <kbd>S-TAB</kbd>   | <kbd>ESC [ 9 ; 2 u</kbd>   | <kbd>C-3</kbd>  | <kbd>ESC [ 5 1 ; 5 u</kbd> |
| <kbd>C-TAB</kbd>   | <kbd>ESC [ 9 ; 5 u</kbd>   | <kbd>C-4</kbd>  | <kbd>ESC [ 5 2 ; 5 u</kbd> |
| <kbd>C-S-TAB</kbd> | <kbd>ESC [ 9 ; 6 u</kbd>   | <kbd>C-5</kbd>  | <kbd>ESC [ 5 3 ; 5 u</kbd> |
| <kbd>S-SP</kbd>    | <kbd>ESC [ 3 2 ; 2 u</kbd> | <kbd>C-6</kbd>  | <kbd>ESC [ 5 4 ; 5 u</kbd> |
| <kbd>C-S-SP</kbd>  | <kbd>ESC [ 3 2 ; 6 u</kbd> | <kbd>C-7</kbd>  | <kbd>ESC [ 5 5 ; 5 u</kbd> |
| <kbd>S-BS</kbd>    | <kbd>ESC [ 8 ; 2 u</kbd>   | <kbd>C-8</kbd>  | <kbd>ESC [ 5 6 ; 5 u</kbd> |
| <kbd>C-S-BS</kbd>  | <kbd>ESC [ 8 ; 6 u</kbd>   | <kbd>C-9</kbd>  | <kbd>ESC [ 5 7 ; 5 u</kbd> |

For the detailed description, please see
[this section](https://github.com/akinomyoga/ble.sh/wiki/Manual-%C2%A73-Key-Binding#36-settings-for-modifyotherkeys) in the manual.

The terminals supporting `modifyOtherKeys` include xterm, mintty, iTerm2, foot, and zutty.

References:

- [[Bash 3.2 in macOS] keymap 'emacs' is not defined. · Issue #33 · akinomyoga/ble.sh](https://github.com/akinomyoga/ble.sh/issues/33#issuecomment-573400356)
- [How hard would it be to turn this into one? | Hacker News](https://news.ycombinator.com/item?id=27215674)
- [Multiline mode exec remapping · Issue #370 · akinomyoga/ble.sh](https://github.com/akinomyoga/ble.sh/issues/370#issuecomment-1841286706)
- [Manual §3 Key Binding · akinomyoga/ble.sh Wiki](https://github.com/akinomyoga/ble.sh/wiki/Manual-%C2%A73-Key-Binding#36-settings-for-modifyotherkeys)
- [Manual A2 Terminal Settings · akinomyoga/ble.sh Wiki](https://github.com/akinomyoga/ble.sh/wiki/Manual-A2-Terminal-Settings)
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to run the command by a single <kbd>RET</kbd> in nsearch mode?</summary>

You can specify `immediate-accept` option to the nsearch widget.
For example, when you configure <kbd>up</kbd> and <kbd>down</kbd> for nsearch,

```bash
ble-bind -f up 'history-search-backward immediate-accept'
ble-bind -f down 'history-search-forward immediate-accept'
```

Links: [comment](https://github.com/akinomyoga/ble.sh/issues/80#issuecomment-826129833)
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to run the command by <kbd>RET</kbd> / <kbd>C-m</kbd> in MULTILINE mode?</summary>

```bash
# For emacs editing mode
ble-bind -m emacs -f 'C-m' 'accept-line'
ble-bind -m emacs -f 'RET' 'accept-line'

# For vim editing mode
ble-bind -m vi_imap -f 'C-m' 'accept-line'
ble-bind -m vi_imap -f 'RET' 'accept-line'
ble-bind -m vi_nmap -f 'C-m' 'accept-line'
ble-bind -m vi_nmap -f 'RET' 'accept-line'
```
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to run multiple widgets with a single key sequence?</summary>

You can define your own widget by creating a function of the name `ble/widget/YOUR_WIDGET_NAME`
and calls multiple widgets there as illustrated in the following example.
It is highly recommended to prefix the widget name with `YOUR_NAME/`, `my/`, `blerc/`, `dotfiles/`, etc.
in order not to conflict with the names of the existing standard widgets.

```bash
# Example of calling multiple widgets with the key C-t
function ble/widget/my/example1 {
  ble/widget/beginning-of-logical-line
  ble/widget/insert-string 'echo $('
  ble/widget/end-of-logical-line
  ble/widget/insert-string ')'
}
ble-bind -f C-t my/example1
```
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to kill/copy words including the spaces preceding them?</summary>

```bash
# blerc

ble-bind -f C-w 'kill-region-or kill-uword'
ble-bind -f M-w 'copy-region-or copy-uword'
```
</details>

## Highlighting

<!-- ###################################################################### -->
<details><summary>🎨 Can I import filename highlighting settings from <code>$LS_COLORS</code>?</summary>

```bash
# blerc
bleopt filename_ls_colors="$LS_COLORS"
```
Links:
<!-- [O](https://github.com/trapd00r/zsh-syntax-highlighting-filetypes), -->
[S](https://github.com/akinomyoga/ble.sh/issues/19#issuecomment-447623999)
</details>

<!-- ###################################################################### -->
<details><summary>🎨 Can I use SGR parameters to configure faces?</summary>

```bash
# blerc
ble-face filename_directory=sgrspec:'1;34'
```
Links: [R](https://github.com/akinomyoga/ble.sh/issues/19)
</details>

## Completions

<!-- ###################################################################### -->
<details><summary>⚙️ How to turn off auto-complete?</summary>

```bash
# blerc
bleopt complete_auto_complete=
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/23)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to set a delay of auto-complete?</summary>

```bash
# blerc

# Example 1: 300 msec
bleopt complete_auto_delay=300

# Example 2: 10 msec
bleopt complete_auto_delay=10
```
<!-- Links: [E](https://github.com/maxstu/Dotfiles/blob/c05ba7b816dfa359edcd5d2444b00b74c148e544/.config/blerc#L256) -->
</details>

<!-- ###################################################################### -->
<details><summary>🎨 How to change the color of suggestions of auto-complete?</summary>

```bash
# blerc

# Example 1
ble-face auto_complete='fg=242,bg=235'

# Example 2
ble-face auto_complete='fg=white,bg=69'

# Example 3
ble-face auto_complete='fg=240,underline,italic'

# Example 4
ble-face auto_complete='fg=gray'

# Example 5
ble-face auto_complete='fg=242,italic'
```
Links: [Q](https://superuser.com/questions/1512618/autocompletion-background-colour-in-ble-sh).
<!-- [E](https://github.com/maxstu/Dotfiles/blob/c05ba7b816dfa359edcd5d2444b00b74c148e544/.config/blerc#L305), -->
<!-- [E](https://github.com/MohamedElsiddig/MyDotFiles/blob/afbe74f3a9938aa862c45b3308d2365dc974a0fb/blerc#L324) -->
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to accept the suggestion by auto-complete by <kbd>TAB</kbd>?</summary>

```bash
# blerc

ble-bind -m auto_complete -f C-i auto_complete/insert
ble-bind -m auto_complete -f TAB auto_complete/insert
```
</details>

<!-- ###################################################################### -->
<details><summary>⌨ Can I change the word delimiter for <kbd>M-right</kbd> to accept a word in auto-complete?</summary>

Ble option [`complete_auto_wordbreaks`](https://github.com/akinomyoga/ble.sh/wiki/Manual-%C2%A77-Completion#734-bleopt-complete_auto_wordbreaks-emptynon-empty-v04) can be used to configure the word delimiter in auto-complete mode.

```bash
# Example 1: spaces (default)
bleopt complete_auto_wordbreaks=$' \t\n'

# Example 2: spaces + /
bleopt complete_auto_wordbreaks=$' \t\n/'
```

Links: [A](https://github.com/akinomyoga/ble.sh/issues/33#issuecomment-573535339)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to enable case-insensitive completion?</summary>

```bash
# blerc
bind 'set completion-ignore-case on'
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/32)
</details>

<!-- ###################################################################### -->
<details><summary>⌨ How to cancel menu-complete?</summary>

Press <kbd>C-g</kbd>.

Links: [Q](https://github.com/akinomyoga/ble.sh/issues/34)
</details>

## Prompt

<!-- ###################################################################### -->
<details><summary>⚙️ How to turn off the exit status mark <code>[ble: exit ???]</code>?</summary>

```bash
# blerc
bleopt exec_errexit_mark=
```

By default, `ble.sh` outputs a line like `[ble: exit ???]` after the command with non-zero exit status.
To turn off this behavior, you can set empty string to the ble option `exec_errexit_mark`.

Links: [Q](https://superuser.com/questions/1512618/autocompletion-background-colour-in-ble-sh#comment2288342_1512656)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to hide the mode line in Vim editing mode</summary>

Links: [this comment](https://github.com/akinomyoga/ble.sh/issues/57#issuecomment-631273762)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to show current vim mode in the prompt</summary>

See [this comment](https://github.com/akinomyoga/ble.sh/issues/57#issuecomment-631273762)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to achieve p10k transient prompt in ble.sh</summary>

See [this comment](https://github.com/akinomyoga/ble.sh/issues/57#issuecomment-631870907)
</details>

<!-- ###################################################################### -->
<details><summary>⚙️ How to print the command time in the prompt</summary>

See [this comment](https://github.com/akinomyoga/ble.sh/issues/57#issuecomment-631870907)
</details>

## Misc

<!-- ###################################################################### -->
<details><summary>⚙️ Can I share the command history with other bash sessions?</summary>

```bash
# blerc
bleopt history_share=1
```
Links: [S](https://github.com/akinomyoga/ble.sh/issues/24#issuecomment-507234933)
</details>

---
[ [[日本語|質問と回答]] | **English** ]
