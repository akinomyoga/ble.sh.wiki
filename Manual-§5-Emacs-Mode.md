[ [[日本語|説明書-§5-Emacs]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| **§5 Emacs**
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]]

# 5. Emacs editing mode

Emacs editing mode is essentially the same as what is described in [[§4 Editing|Manual-§4-Editing]].
The specific bindings in Emacs editing mode explained here.

## 5.1 Editing

**Character insert and delete**

| Key combination                | Widget                                         | Description                                                       |
|:------------------------------:|:-----------------------------------------------|:------------------------------------------------------------------|
| <kbd>C-q</kbd>, <kbd>C-v</kbd> | `emacs/quoted-insert`                          | Insert the next character before key decode                       |
| <kbd>paste_begin</kbd>         | `emacs/bracketed-paste`                        | Start Bracketed Paste Mode                                        |
| <kbd>C-d</kbd>                 | `delete-region-or delete-forward-char-or-exit` | Delete the selection or the forward character, or exit the shell  |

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

| Key combination  | Widget                          | Description                           |
|:----------------:|:--------------------------------|:--------------------------------------|
| <kbd>M-^</kbd>   | `history-expand-line`           | Perform history expansions            |
| <kbd>SP</kbd>    | `magic-space`                   | Perform expansions and insert a space |
| <kbd>M-C-e</kbd> | `shell-expand-line`             | Perform shell expansions              |
| <kbd>M-&</kbd>   | `tilde-expand`                  | Perform tilde expansions              |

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

## 5.3 Settings specific to Emacs editing mode

Settings specific to Emacs editing mode needs to be performed through the hook `keymap_emacs_load`.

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

----
[ [[日本語|説明書-§5-Emacs]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| **§5 Emacs**
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]]
