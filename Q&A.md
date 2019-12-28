[ [[日本語|質問と回答]] | **English** ]

## Q1. Can I import filename highlighting settings from `LS_COLORS`?
```bash
# blerc
bleopt filename_ls_colors="$LS_COLORS"
```
Links: [O](https://github.com/trapd00r/zsh-syntax-highlighting-filetypes),
[S](https://github.com/akinomyoga/ble.sh/issues/19#issuecomment-447623999)


## Q2. Can I use SGR parameters to configure faces?
```bash
# blerc
ble-color-setface filename_directory sgrspec:'1;34'
```
Links: [R](https://github.com/akinomyoga/ble.sh/issues/19)


## Q3. How to turn off auto-complete?
```bash
# blerc
bleopt complete_auto_complete=
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/23)


## Q4. How to set a delay of auto-complete?
```bash
# blerc

# Example 1: 300 msec
bleopt complete_auto_delay=300

# Example 2: 10 msec
bleopt complete_auto_delay=10
```
Links: [E](https://github.com/maxstu/Dotfiles/blob/c05ba7b816dfa359edcd5d2444b00b74c148e544/.config/blerc#L256)


## Q5. Can I share command history with other bash sessions?
```bash
# blerc
bleopt history_share=1
```
Links: [S](https://github.com/akinomyoga/ble.sh/issues/24#issuecomment-507234933)


## Q6. How to bind "simultaneous key combinations" (as in `key-chord.el` or `vim-arpeggio`)?
```bash
# blerc

# Example 1: Bind j&k with timeout of 40 msec
blehook/eval-after-load keymap_vi "
  ble-bind -m vi_imap -f 'j k' 'vi_imap/normal-mode'
  ble-bind -m vi_imap -f 'k j' 'vi_imap/normal-mode'
  ble-bind -m vi_imap -T j 40
  ble-bind -m vi_imap -T k 40"

# Example 2: Use library "vim-arpeggio.sh"
source "$_ble_base/lib/vim-arpeggio.sh"
bleopt vim_arpeggio_timeoutlen=40
blehook/eval-after-load keymap_vi '
  ble/lib/vim-arpeggio.sh/bind -f jk vi_imap/normal-mode'
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/31)


## Q7. How to edit a command line in vim (like <kbd>v</kbd> in default Bash `vi-command` map)?
```bash
# blerc

# Example 1: Bind "C-x C-v" for Emacs mode
VISUAL='vim -X'
blehook/eval-after-load keymap_emacs "
  ble-bind -m emacs -f 'C-x C-v' 'edit-and-execute-command'"

# Example 2: Bind "C-x C-v" for Vim mode
VISUAL='vim -X'
blehook/eval-after-load keymap_vi "
  ble-bind -m vi_imap -f 'C-x C-v' 'edit-and-execute-command'
  ble-bind -m vi_nmap -f 'C-x C-v' 'vi-command/edit-and-execute-command'"
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/31#issuecomment-550660964)


## Q8. How to enable case-insensitive completion?
```bash
# blerc
bind 'set completion-ignore-case on'
```
Links: [Q](https://github.com/akinomyoga/ble.sh/issues/32)


## Q9. How to change the color of suggestions of auto-complete?
```bash
# blerc

# Example 1
ble-color-setface auto_complete fg=242,bg=235

# Example 2
ble-color-setface auto_complete fg=white,bg=69

# Example 3
ble-color-setface auto_complete fg=240,underline,italic

# Example 4
ble-color-setface auto_complete fg=gray

# Example 5
ble-color-setface auto_complete fg=242,italic
```
Links: [Q](https://superuser.com/questions/1512618/autocompletion-background-colour-in-ble-sh),
[E](https://github.com/maxstu/Dotfiles/blob/c05ba7b816dfa359edcd5d2444b00b74c148e544/.config/blerc#L305),
[E](https://github.com/MohamedElsiddig/MyDotFiles/blob/afbe74f3a9938aa862c45b3308d2365dc974a0fb/blerc#L324)


## Q10. How to turn off the exit status mark `[ble: exit ???]`?

```bash
# blerc
bleopt exec_errexit_mark=
```

By default, `ble.sh` outputs a line like `[ble: exit ???]` after the command with non-zero exit status.
To turn off this behavior, you can set empty string to the ble option `exec_errexit_mark`.

Links: [Q](https://superuser.com/questions/1512618/autocompletion-background-colour-in-ble-sh#comment2288342_1512656)

---
[ [[日本語|質問と回答]] | **English** ]
