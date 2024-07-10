[ [[日本語|説明書-§5-Emacs]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| **§5 Emacs**
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]

# 5. Emacs editing mode

Emacs editing mode is essentially the same as what is described in [[§4 Editing|Manual-§4-Editing]].
The specific bindings in Emacs editing mode explained here.

## 5.1 Editing

**Character insert and delete**

| Key combination                | Widget                                         | Description                                                      |
|:------------------------------:|:-----------------------------------------------|:-----------------------------------------------------------------|
| <kbd>C-q</kbd>, <kbd>C-v</kbd> | `emacs/quoted-insert`                          | Insert the next key-input characters literally                   |
| <kbd>paste_begin</kbd>         | `emacs/bracketed-paste`                        | Start Bracketed Paste Mode                                       |
| <kbd>C-d</kbd>                 | `delete-region-or delete-forward-char-or-exit` | Delete the selection or the forward character, or exit the shell |

**Undo & Redo**

| Key combination                                                                                         | Widget         | Description                |
|:-------------------------------------------------------------------------------------------------------:|:---------------|:---------------------------|
| <kbd>C-_</kbd>, <kbd>C-DEL</kbd>, <kbd>C-BS</kbd>, <kbd>C-/</kbd>, <kbd>C-x u</kbd>, <kbd>C-x C-u</kbd> | `emacs/undo`   | Undo                       |
| <kbd>C-x U</kbd>, <kbd>C-x C-S-u</kbd>                                                                  | `emacs/redo`   | Redo                       |
| <kbd>M-r</kbd>                                                                                          | `emacs/revert` | Restore the original text  |

**Internal use**

| Key combination                   | Widget                    |
|:---------------------------------:|:--------------------------|
| <kbd>\_\_attach\_\_</kbd>         | `safe/__attach__`         |
| <kbd>\_\_before\_widget\_\_</kbd> | `emacs/__before_widget__` |
| <kbd>\_\_after\_widget\_\_</kbd>  | `emacs/__after_widget__`  |
| <kbd>C-\</kbd>, <kbd>C-^</kbd>    | `bell`                    |

## 5.2 Shell operations

**Expansions**

| Key combination  | Widget                | Description                                                                                  |
|:----------------:|:----------------------|:---------------------------------------------------------------------------------------------|
| <kbd>M-^</kbd>   | `history-expand-line` | Perform history expansions                                                                   |
| <kbd>SP</kbd>    | `magic-space`         | Perform expansions and insert a space                                                        |
| <kbd>/</kbd>     | `magic-slash`         | Perform named directory expansions (sabbrev expansions starting with `~`) and insert a slash |
| <kbd>M-C-e</kbd> | `shell-expand-line`   | Perform shell expansions                                                                     |
| <kbd>M-&</kbd>   | `tilde-expand`        | Perform tilde expansions                                                                     |

**Run command or cancel**

| Key combination                                      | Widget                          | Description                                                          |
|:----------------------------------------------------:|:--------------------------------|:---------------------------------------------------------------------|
| <kbd>C-c</kbd>                                       | `discard-line`                  | Discard the contents of the current line                             |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                     | `accept-line`                   | Execute the current line                                             |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                       | `accept-single-line-or-newline` | Execute the current line (in single-line mode) or insert a newline   |
| <kbd>C-o</kbd>                                       | `accept-and-next`               | Execute the current line and go to the next history entry            |
| <kbd>C-x C-e</kbd>                                   | `edit-and-execute-command`      | Edit and execute the current command                                 |
| <kbd>M-#</kbd>                                       | `insert-comment`                | Insert comments                                                      |
| <kbd>C-g</kbd>, <kbd>C-x C-g</kbd>, <kbd>C-M-g</kbd> | `bell`                          | Cancel                                                               |

**Miscellaneous**

| Key combination                | Widget                  | Description                      |
|:------------------------------:|:------------------------|:---------------------------------|
| <kbd>C-l</kbd>                 | `clear-screen`          | Clear screen and redraw the line |
| <kbd>C-M-l</kbd>               | `redraw-line`           | Redraw the line                  |
| <kbd>f1</kbd>                  | `command-help`          | Show help of the current command |
| <kbd>C-x C-v</kbd>             | `display-shell-version` | Display the shell version        |
| <kbd>C-z</kbd>, <kbd>M-z</kbd> | (command) `fg`          | Resume the stopped job           |

## 5.3 Settings specific to Emacs editing mode<a id="sec-emacs-mode-settings" href="#user-content-sec-emacs-mode-settings">†</a>

Settings specific to Emacs editing mode can be performed through the hook `keymap_emacs_load`.

```bash
# blerc (Example)

function my/emacs-load-hook {
  # Settings for Emacs editing mode
  ...
}

blehook/eval-after-load keymap_emacs my/emacs-load-hook
# ble-0.3 and before
# ble/array#push _ble_keymap_emacs_load_hook my/emacs-load-hook
```

### 5.3.1 Bleopt `prompt_emacs_mode_indicator` (Prompt string) (v0.4)<sup><a id="bleopt-prompt_emacs_mode_indicator" href="#user-content-bleopt-prompt_emacs_mode_indicator">†</a></sup>

This option specifies the content of the mode indicator shown in the information line as a prompt sequence.

[ Note: Please specify the following settings through the hook `keymap_emacs_load`.
See [the code example at the section beginning](#user-content-sec-emacs-mode-settings). ]

```bash
# hook:keymap_emacs_load

# default
bleopt prompt_emacs_mode_indicator='\q{keymap:emacs/mode-indicator}'
```

### 5.3.2 Prompt sequence `\q{keymap:emacs/mode-indicator}` (v0.4)<sup><a id="backslash-keymap-emacs-mode-indicator" href="#user-content-backslash-keymap-emacs-mode-indicator">†</a></sup>

This is expanded to the mode name and hints in the multiline editing mode.
When it is not in the multiline editing mode, this is expanded to an empty string.

```
\q{keymap:emacs/mode-indicator}  # Example result: -- MULTILINE -- (RET or C-m: insert a newline, C-j: run)
```

### 5.3.3 Bleopt `keymap_emacs_mode_string_multiline` (ANSI escape sequences) (v0.4)<sup><a id="bleopt-keymap_emacs_mode_string_multiline" href="#user-content-bleopt-keymap_emacs_mode_string_multiline">†</a></sup>

This option specifies the mode name in the multiline editing mode used by the prompt sequence `\q{keymap:emacs/mode-indicator}`.

[ Note: Please specify the following settings through the hook `keymap_emacs_load`.
See [the code example at the section beginning](#user-content-sec-emacs-mode-settings). ]

```bash
# hook:keymap_emacs_load

# default
bleopt keymap_emacs_mode_string_multiline=$'\e[1m-- MULTILINE --\e[m'

# Do not show the mode string in the multiline editing mode
bleopt keymap_emacs_mode_string_multiline=
```

----
[ [[日本語|説明書-§5-Emacs]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| **§5 Emacs**
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]
