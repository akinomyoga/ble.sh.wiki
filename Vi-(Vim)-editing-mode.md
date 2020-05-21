[ [[日本語|Vi-(Vim)-編集モード]] | **English** ]

# 1. Enabling vi/vim editing mode

Vi/vim editing mode will be enabled by **one** of the following settings.

## With a `inputrc` setting

In `~/.inputrc`

```inputrc
$if Bash
  set editing-mode vi
$endif
```

## With `set -o vi` in `~/.bashrc`
Another way is to use `set -o vi` in `~/.bashrc`.

```bash
if [[ $- == *i* ]]; then # in interactive session
  set -o vi
fi
```

## With `bind` in `~/.bashrc`
Or, the following setting also enables the vi/vim mode.

```bash
if [[ $- == *i* ]]; then # in interactive session
  bind 'set editing-mode vi'
fi
```

## With `ble.sh` setting in `~/.blerc`
The following setting in `~/.blerc` also enables the vi/vim mode. This setting overwrites all the other settings presented so far, i.e., settings like `set -o emacs`, etc. will be overwritten.

```bash
bleopt default_keymap=vi
```

# 2. Setting timeout for `ESC`

The total timeout for <kbd>ESC</kbd> is the sum of all the timeouts on the route from your terminal to Bash. Each timeout can be configured as shown here:

## Timeout of `stty`
The timeout in pseudo-terminal handler can be configured by `stty`. Usually the default timeout is `0`. The timeout can be changed by the following command. The unit is 1/10 second.

```bash
# in ~/.bashrc
stty time 0
```

## Timeout of Bash 4.3
In Bash 4.3 or later, the timeout for Readline can be configured by readline variable `keyseq-timeout`. The readline variable can be specified in `~/.inputrc` file. The unit is millisecond.

```inputrc
# in ~/.inputrc
$if Bash
  set keyseq-timeout 1
$endif
```

Instead of specifying in `~/.inputrc`, the variable can also be changed in `~/.bashrc` with the following command.

```bash
# in ~/.bashrc
bind 'set keyseq-timeout 1'
```

## Timeout of `screen`
If you use terminal multiplexers, they also have timeouts. The timeout for GNU Screen can be configured in `~/.screenrc` as follows. The unit is millisecond. Also any key bindings of `bindkey -t` starting with an escape character should not be defined since the option `-t` disables the timeout of the escape characater.

```sh
# in ~/.screenrc
maptimeout 1
```

## Timeout of `tmux`
The timeout for tmux can be configured in `~/.tmux.conf`. The unit is millisecond.

```sh
# in ~/.tmux.conf
set -sg escape-time 1
```

# 3. Possible preferences

Settings for vi/vim mode can be registered to blehook `keymap_vi_load`. The settings can be registered to the hook by the following code:

```bash
# blerc

function blerc/vim-mode-hook {

  # Write your settings for vi/vim mode here

}
blehook/eval-after-load keymap_vi blerc/vim-mode-hook
# ble-0.3 and before
# ble/array#push _ble_keymap_vi_load_hook blerc/vim-load-hook
```

## Mode lines

In vi/vim mode, the mode line is shown in the form **`-- INSERT --`** (for insert mode) or **`~`** (for normal mode).
The mode line can be disable by the following setting:

```bash
# ble-0.4
bleopt keymap_vi_mode_show=
```

The mode name for the normal mode can be change by `keymap_vi_mode_string_nmap` option:

```bash
# in blehook keymap_vi_load
bleopt keymap_vi_mode_string_nmap=$'\e[1m-- NORMAL --\e[m'
```

If you don't want to show a mode name in the normal mode, please add the following instead:

```bash
# in blehook keymap_vi_load
bleopt keymap_vi_mode_string_nmap=
```

## Cursor shape for each mode
By bleopt variables `term_vi_?map`, control sequences to be sent on entering each mode can be specified. For example, if your terminal supports some of `DECSCUSR`, the following settings implement the cursor shape switching in each mode.

```bash
bleopt keymap_vi_nmap_cursor:=2
bleopt keymap_vi_imap_cursor:=5
bleopt keymap_vi_omap_cursor:=4
bleopt keymap_vi_xmap_cursor:=2
bleopt keymap_vi_cmap_cursor:=0
```

If your terminal actually supports `Ss` entry although it's not shown in `terminfo`, you can directly override the terminal information of `ble.sh` as:

```bash
_ble_term_Ss=$'\e[@1 q'
```

## (Insert mode) `SP`: magic-space / insert space
The default mapping of <kbd>SP</kbd> is `magic-space` which performs history and sabbrev expansion before inserting a space. If you want to have just a space without expansions, please add the following setting.

```bash
ble-bind -m vi_imap -f 'SP' 'self-insert'
```

## (Insert mode) `C-k`: kill-forward-line / digraphs
The default mapping of <kbd>C-k</kbd> is `kill-forward-line`. If you want to input digraphs with `<C-k>{char1}{char2}`, please add the following setting:

```bash
ble-bind -m vi_imap -f 'C-k' 'vi_imap/insert-digraph'
```

## (Insert mode) `C-o`: single-command-mode / accept-and-next

The default mapping of <kbd>C-o</kbd> is `vi_imap/single-command-mode`. If you want to execute the current command line and load the next history entry with <kbd>C-o</kbd>, please add the following setting:

```bash
ble-bind -m vi_imap -f 'C-o' 'accept-and-next'
```

Or you may like <kbd>C-@</kbd>, instead of <kbd>C-o</kbd>, bound to `accept-and-next`:

```bash
ble-bind -m vi_imap -f 'C-@' 'accept-and-next'
```

## `surround.vim`

Some of the functionalities are imported from [github.com:tpope/vim-surround](https://github.com/tpope/vim-surround). To use them add the following setting in keymap_vi_load hook:

```bash
# in blehook keymap_vi_load
source "$_ble_base/lib/vim-surround.sh"
```

Currently only `ys`, `yss`, `yS`, `ySS`, `cs`, `ds`, `vS`, `vgS` are supported.

The implementation `vim-surround.sh` supports configurable replacements used by `ys` and `cs` with `bleopt` variables. The following codes show example configuration.

```bash
# in blehook keymap_vi_load
bleopt vim_surround_45:=$'$( \r )' # for ysiw-
bleopt vim_surround_61:=$'$(( \r ))' # for ysiw=
bleopt vim_surround_q:=\' # for ysiwq
bleopt vim_surround_Q:=\" # for ysiwQ
```

The variables of the form `vim_surround_{number}` is the setting for the Unicode character `{number}` specified in decimal. The variables of the form `vim_surround_{alpha}` is the setting for the character `{alpha}`. The form `vim_surround_{alpha}` is selected if both forms are defined for a character. If the value contains <kbd>CR</kbd> (`$'\r'` in bash scripts), the value is split into two parts with the first <kbd>CR</kbd>; the first and second part is used for the left and right enclosing delimiters, respectively. If the value does not contain <kbd>CR</kbd>, the value is directly used for both of the left and right delimiters.

----
[ [[日本語|Vi-(Vim)-編集モード]] | **English** ]
