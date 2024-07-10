[ [[日本語|説明書-§6-Vim]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| **§6 Vim**
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]

# 6. Vim editing mode

In Vim editing mode, the base keymap is insert mode `vi_imap`,
and other modes such as normal mode `vi_nmap`, operator-pending mode `vi_omap`,
visual mode `vi_xmap`, select mode `vi_smap` and command-line mode `vi_cmap`
can be entered through various key operations.
Most of the operations available in `vi_imap` are described in [[§4 Edit|Manual-§4-Editing]].

## 6.1 Common commands

### 6.1.1 Count

In `vi_nmap`, `vi_omap` and `vi_xmap`, an integer argument called *count* can be specified for the succeeding command.

| Key combination | Widget                  |
|:---------------:|:------------------------|
| <kbd>0</kbd>    | `vi-command/append-arg` |
| <kbd>1</kbd>    | `vi-command/append-arg` |
| <kbd>2</kbd>    | `vi-command/append-arg` |
| <kbd>3</kbd>    | `vi-command/append-arg` |
| <kbd>4</kbd>    | `vi-command/append-arg` |
| <kbd>5</kbd>    | `vi-command/append-arg` |
| <kbd>6</kbd>    | `vi-command/append-arg` |
| <kbd>7</kbd>    | `vi-command/append-arg` |
| <kbd>8</kbd>    | `vi-command/append-arg` |
| <kbd>9</kbd>    | `vi-command/append-arg` |

When no *count* has been specified, <kbd>0</kbd> behaves as a *motion* to the beginning of the line.
The key from <kbd>1</kbd> to <kbd>9</kbd> specifies a new *count*.
When *count* is specified, the key from <kdb>0</kbd> to <kbd>9</kbd> adds a new digit to the existing *count*.
The interpretation of *count* depends on the succeeding command.

### 6.1.2 Register

In `vi_nmap` and `vi_xmap`, a *register* for the succeeding command can be set.

| Key combination     | Widget                    | Description         |
|:-------------------:|:--------------------------|:--------------------|
| <kbd>" {char}</kbd> | `vi-command/register`     | Set register        |

### 6.1.3 Operator

In `vi_nmap`, `vi_omap` and `vi_xmap`, various operators are available.
When the operator is called in `vi_nmap`, it enters `vi_omap` after recording the operator.
When the operator is called in `vi_xmap`, the operator is applied to the selected region.
When the operator is called in `vi_omap`, the operator is applied to the current line if the operator matches with the recorded one.

| Key combination                                             | Widget                                     | Description                                                                    |
|:-----------------------------------------------------------:|:-------------------------------------------|:-------------------------------------------------------------------------------|
| <kbd>y</kbd>                                                | `vi-command/operator y`                    | Copy                                                                           |
| <kbd>d</kbd><br/><kbd>x</kbd>, <kbd>delete</kbd> (vi_xmap)  | `vi-command/operator d`                    | Cut                                                                            |
| <kbd>c</kbd><br/><kbd>s</kbd> (vi_xmap)                     | `vi-command/operator c`                    | Cut and enter insert mode                                                      |
| <kbd><</kbd>                                                | `vi-command/operator indent-left`          | Increase indentation                                                           |
| <kbd>></kbd>                                                | `vi-command/operator indent-right`         | Decrease indentation                                                           |
| <kbd>!</kbd>                                                | `vi-command/operator filter`               | Filter by specified command                                                    |
| <kbd>g \~</kbd><br/><kbd>\~</kbd> (vi_omap/vi_xmap)         | `vi-command/operator toggle_case`          | Toggle cases                                                                   |
| <kbd>g u</kbd><br/><kbd>u</kbd> (vi_omap/vi_xmap)           | `vi-command/operator u`                    | Convert to lowercase                                                           |
| <kbd>g U</kbd><br/><kbd>U</kbd> (vi_omap/vi_xmap)           | `vi-command/operator U`                    | Convert to uppercase                                                           |
| <kbd>g ?</kbd><br/><kbd>?</kbd> (vi_omap)                   | `vi-command/operator rot13`                | Encrypt by rot13                                                               |
| <kbd>g q</kbd><br/><kbd>q</kbd> (vi_omap)                   | `vi-command/operator fold`                 | Fold lines to fit into some width                                              |
| <kbd>g w</kbd>                                              | `vi-command/operator fold-preserve-point`  | Fold lines to fit into some width and go to the original position in the text  |
| <kbd>g @</kbd>                                              | `vi-command/operator map`                  | See `bleopt keymap_vi_operatorfunc`                                            |

### 6.1.4 Motion

*Motion* is a type of command that moves the cursor position which may be combined with operators.
*Motion* can be used in `vi_nmap`, `vi_omap` and `vi_xmap`.
When a *motion* is called in `vi_nmap` and `vi_xmap`, the cursor is moved to the corresponding position.
When a *motion* is called in `vi_omap`,
the recorded operator is applied to the region between the current position and the target position, and then it turns back to `vi_nmap`.

**Motion to the beginning or end of the line**

| Key combination                               | Widget                                    | type      |
|:---------------------------------------------:|:------------------------------------------|:---------:|
| <kbd>home</kbd>                               | `vi-command/beginning-of-line`            | exclusive |
| <kbd>$</kbd>, <kbd>end</kbd>                  | `vi-command/forward-eol`                  | inclusive |
| <kbd>^</kbd>                                  | `vi-command/first-non-space`              | exclusive |
| <kbd>_</kbd>                                  | `vi-command/first-non-space-forward`      | linewise  |
| <kbd>+</kbd>, <kbd>C-m</kbd>, <kbd>RET</kbd>  | `vi-command/forward-first-non-space`      | linewise  |
| <kbd>-</kbd>                                  | `vi-command/backward-first-non-space`     | linewise  |
| <kbd>g 0</kbd>, <kbd>g home</kbd>             | `vi-command/beginning-of-graphical-line`  | exclusive |
| <kbd>g ^</kbd>                                | `vi-command/graphical-first-non-space`    | exclusive |
| <kbd>g $</kbd>, <kbd>g end</kbd>              | `vi-command/graphical-forward-eol`        | inclusive |
| <kbd>g m</kbd>                                | `vi-command/middle-of-graphical-line`     | exclusive |
| <kbd>g _</kbd>                                | `vi-command/last-non-space`               | inclusive |

**Characterwise motion**

| Key combination                                               | Widget                          | type      |
|:-------------------------------------------------------------:|:--------------------------------|:---------:|
| <kbd>h</kbd>, <kbd>left</kbd>                                 | `vi-command/backward-char`      | exclusive |
| <kbd>l</kbd>, <kbd>right</kbd>                                | `vi-command/forward-char`       | exclusive |
| <kbd>C-?</kbd>, <kbd>DEL</kbd>, <kbd>C-h</kbd>, <kbd>BS</kbd> | `vi-command/backward-char wrap` | exclusive |
| <kbd>SP</kbd>                                                 | `vi-command/forward-char wrap`  | exclusive |

**Linewise motion**

| Key combination                                               | Widget                                | type      |
|:-------------------------------------------------------------:|:--------------------------------------|:---------:|
| <kbd>j</kbd>, <kbd>down</kbd>, <kbd>C-n</kbd>, <kbd>C-j</kbd> | `vi-command/forward-line`             | linewise  |
| <kbd>k</kbd>, <kbd>up</kbd>, <kbd>C-p</kbd>                   | `vi-command/backward-line`            | linewise  |
| <kbd>g j</kbd>, <kbd>g down</kbd>                             | `vi-command/graphical-forward-line`   | exclusive |
| <kbd>g k</kbd>, <kbd>g up</kbd>                               | `vi-command/graphical-backward-line`  | exclusive |

**Wordwise motion**

| Key combination     | Widget                          | type      |
|:-------------------:|:--------------------------------|:---------:|
| <kbd>w</kbd>        | `vi-command/forward-vword`      | exclusive |
| <kbd>W</kbd>        | `vi-command/forward-uword`      | exclusive |
| <kbd>b</kbd>        | `vi-command/backward-vword`     | exclusive |
| <kbd>B</kbd>        | `vi-command/backward-uword`     | exclusive |
| <kbd>e</kbd>        | `vi-command/forward-vword-end`  | inclusive |
| <kbd>E</kbd>        | `vi-command/forward-uword-end`  | inclusive |
| <kbd>g e</kbd>      | `vi-command/backward-vword-end` | inclusive |
| <kbd>g E</kbd>      | `vi-command/backward-uword-end` | inclusive |
| <kbd>C-right</kbd>  | `vi-command/forward-vword`      | exclusive |
| <kbd>S-right</kbd>  | `vi-command/forward-vword`      | exclusive |
| <kbd>C-left</kbd>   | `vi-command/backward-vword`     | exclusive |
| <kbd>S-left</kbd>   | `vi-command/backward-vword`     | exclusive |

**Other motion**

| Key combination     | Widget                          | Type          |  Description                                                                                                      |
|:-------------------:|:--------------------------------|:-------------:|:------------------------------------------------------------------------------------------------------------------|
| <kbd>g o</kbd>      | `vi-command/nth-byte`           | exclusive     | Move before the character that includes `N`[1]th byte                                                             |
| <kbd>\|</kbd>       | `vi-command/nth-column`         | exclusive     | Move to the `N`[1]th column                                                                                       |
| <kbd>H</kbd>        | `vi-command/nth-line`           | linewise/jump | Go to the non-space beginning of the `N`[1]th line counting from the top                                          |
| <kbd>L</kbd>        | `vi-command/nth-last-line`      | linewise/jump | Go to the non-space beginning of the `N`[1]th line counting from the bottom                                       |
| <kbd>g g</kbd>      | `vi-command/history-beginning`  | linewise      | Load the `N`[1]th history entry (nmap) / Operate until the non-space beginning of the `N`[1]th line (omap)        |
| <kbd>G</kbd>        | `vi-command/history-end`        | linewise      | Load the `N`th[last] history entry (nmap) / Operate until the non-space beginning of the `N`th[last] line (omap)  |
| <kbd>C-home</kbd>   | `vi-command/first-nol`          | linewise      | Go to the non-space beginning of the `N`[1]th line                                                                |
| <kbd>C-end</kbd>    | `vi-command/last-eol`           | inclusive     | Go to the end of the `N`th[last] line                                                                             |

**Motion to corresponding brackets**

| Key combination     | Widget                                                      | Type                  |
|:-------------------:|:------------------------------------------------------------|:---------------------:|
| <kbd>%</kbd>        | `vi-command/search-matchpair-or vi-command/percentage-line` | inclusive or linewise |

When *count* is not specified, it moves to the corresponding bracket.
When *count* is specified, it moves to the line at the position in the document specified by *count* as percentile.

**Character search**

| Key combination     | Widget                                  | Type      |
|:-------------------:|:----------------------------------------|:---------:|
| <kbd>f</kbd>        | `vi-command/search-forward-char`        | inclusive |
| <kbd>F</kbd>        | `vi-command/search-backward-char`       | exclusive |
| <kbd>t</kbd>        | `vi-command/search-forward-char-prev`   | inclusive |
| <kbd>T</kbd>        | `vi-command/search-backward-char-prev`  | exclusive |
| <kbd>;</kbd>        | `vi-command/search-char-repeat`         | exclusive |
| <kbd>,</kbd>        | `vi-command/search-char-reverse-repeat` | exclusive |

**String search**

| Key combination     | Widget                              | Type      |
|:-------------------:|:------------------------------------|:---------:|
| <kbd>/</kbd>        | `vi-command/search-forward`         | exclusive |
| <kbd>?</kbd>        | `vi-command/search-backward`        | exclusive |
| <kbd>n</kbd>        | `vi-command/search-repeat`          | exclusive |
| <kbd>N</kbd>        | `vi-command/search-reverse-repeat`  | exclusive |
| <kbd>*</kbd>        | `vi-command/search-word-forward`    | exclusive |
| <kbd>#</kbd>        | `vi-command/search-word-backward`   | exclusive |

**Motion to marks**

| Key combination     | Widget                      | Type      |
|:-------------------:|:----------------------------|:---------:|
| <kbd>` {char}</kbd> | `vi-command/goto-mark`      | exclusive |
| <kbd>' {char}</kbd> | `vi-command/goto-mark line` | exclusive |

### 6.1.5 Text objects (txtobj)

The text objects are available in `vi_omap` and `vi_xmap`.
When text objects are used in `vi_omap`, the recorded operator is applied to the specified target.
When text objects are used in `vi_xmap`, the selection is extended to include the specified target.

| Key combination     | Widget                         |
|:-------------------:|:-------------------------------|
| <kbd>i {char}</kbd> | `vi-command/text-object-inter` |
| <kbd>a {char}</kbd> | `vi-command/text-object-outer` |


| `{char}`                                  | Description                               |
|:-----------------------------------------:|:------------------------------------------|
| <kbd>w</kbd>                              | Word (characters of the same kind)        |
| <kbd>W</kbd>                              | Word (non-space characters)               |
| <kbd>"</kbd>                              | Range enclosed by double quotations       |
| <kbd>'</kbd>                              | Range enclosed by single quotations       |
| <kbd>`</kbd>                              | Range enclosed by back quotations         |
| <kbd>(</kbd>, <kbd>)</kbd>, <kbd>b</kbd>  | Range enclosed by parentheses (..)        |
| <kbd>{</kbd>, <kbd>}</kbd>, <kbd>B</kbd>  | Range enclosed by braces {..}             |
| <kbd><</kbd>, <kbd>></kbd>                | Range enclosed by angle brackets <..>     |
| <kbd>[</kbd>, <kbd>]</kbd>                | Range enclosed by brackets [..]           |
| <kbd>t</kbd>                              | Range enclosed by HTML tags               |
| <kbd>s</kbd>                              | Sentence (separated by periods)           |
| <kbd>p</kbd>                              | Paragraph (separated by double new lines) |

### 6.1.6 Miscellaneous commands

The following commands are available in `vi_nmap`, `vi_omap` and `vi_xmap`.

| Key combination        | Widget                       | Description             |
|:----------------------:|:-----------------------------|:------------------------|
| <kbd>:</kbd>           | `vi-command/commandline`     | Enter command-line mode |


The following commands are available in any of `vi_nmap`, `vi_omap`, `vi_xmap` and `vi_smap`.

| Key combination        | Widget                       | Description           |
|:----------------------:|:-----------------------------|:----------------------|
| <kbd>C-z</kbd>         | (shell command) `fg`         | Run `fg` command      |
| <kbd>paste_begin</kbd> | `vi-command/bracketed-paste` | (Internal use)        |

## 6.2 Commands specific to each mode

### 6.2.1 Insert mode (`vi_imap`)

Insert mode can be categorized into three minor modes, (usual) insert mode, replace mode and virtual replace mode.
The key bindings of insert mode is the same as the one described in [[§4 Edit|Manual-§4-Editing]] except for the following ones.

**Switch mode**

| Key combination                   | Widget                                      | Description                                       |
|:---------------------------------:|:--------------------------------------------|:--------------------------------------------------|
| <kbd>insert</kbd>                 | `vi_imap/overwrite-mode`                    | Switch to replace mode                            |
| <kbd>ESC</kbd>, <kbd>C-[</kbd>    | `vi_imap/normal-mode`                       | Switch to normal mode                             |
| <kbd>C-c</kbd>                    | `vi_imap/normal-mode-without-insert-leave`  | Switch to normal mode (without special operation) |
| <kbd>C-o</kbd>                    | `vi_imap/single-command-mode`               | Enter to insert-normal mode                       |

**Edit**

| Key combination | Widget                         | Description                                                                                  |
|:----------------|:-------------------------------|:---------------------------------------------------------------------------------------------|
| <kbd>C-w</kbd>  | `vi_imap/delete-backward-word` | Remove a word                                                                                |
| <kbd>SP</kbd>   | `magic-space`                  | Perform expansions and insert a space                                                        |
| <kbd>/</kbd>    | `magic-slash`                  | Perform named directory expansions (sabbrev expansions starting with `~`) and insert a slash |

**Shell operations**

| Key combination                                 | Widget                          | Description                                |
|:-----------------------------------------------:|:--------------------------------|:-------------------------------------------|
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                | `accept-line`                   | Run command                                |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                  | `accept-single-line-or-newline` | Run command or insert a new line           |
| <kbd>C-g</kbd>, <kbd>C-\\</kbd>, <kbd>C-^</kbd> | `bell`                          | Ring bell and cancel the current operation |
| <kbd>C-l</kbd>                                  | `clear-screen`                  | Clear screen and redraw the line           |
| <kbd>f1</kbd>                                   | `command-help`                  | Show help of the current command           |
| <kbd>C-x C-v</kbd>                              | `display-shell-version`         | Show the shell version                     |
| <kbd>C-x C-e</kbd>                              | `edit-and-execute-command`      | Edit command in the editor and run         |

**Internal use**

| Key combination                   | Widget                      |
|:---------------------------------:|:----------------------------|
| <kbd>\_\_attach\_\_</kbd>         | `vi_imap/__attach__`        |
| <kbd>\_\_default\_\_</kbd>        | `vi_imap/__default__`       |
| <kbd>\_\_before_widget\_\_</kbd>  | `vi_imap/__before_widget__` |

### 6.2.2 Normal mode (`vi_nmap`)

Normal mode can be categorized into two modes, (usual) normal mode and insert-normal mode.
In insert-normal mode, the mode switches to insert mode after one command is applied.

**Cancel**

| Key combination                 | Widget                      | Description           |
|:-------------------------------:|:----------------------------|:----------------------|
| <kbd>ESC</kbd>, <kbd>C-[</kbd>  | `vi-command/bell`           | Ring bell and cancel  |
| <kbd>C-c</kbd>                  | `vi-command/cancel`         | Cancel                |


**Switch mode**

| Key combination                 | Widget                                      | Description                                                         |
|:-------------------------------:|:--------------------------------------------|:--------------------------------------------------------------------|
| <kbd>C-\\ C-n</kbd>             | `nop`                                       | `vi_nmap` (Do nothing)                                              |
| <kbd>a</kbd>                    | `vi_nmap/append-mode`                       | `vi_imap` Enter insert mode after the current character             |
| <kbd>A</kbd>                    | `vi_nmap/append-mode-at-end-of-line`        | `vi_imap` Enter insert mode at the end of the line                  |
| <kbd>i</kbd>, <kbd>insert</kbd> | `vi_nmap/insert-mode`                       | `vi_imap` Enter insert mode before the current character            |
| <kbd>I</kbd>                    | `vi_nmap/insert-mode-at-first-non-space`    | `vi_imap` Enter insert mode at the non-space beginning of the line  |
| <kbd>g I</kbd>                  | `vi_nmap/insert-mode-at-beginning-of-line`  | `vi_imap` Enter insert mode at the beginning of the line            |
| <kbd>o</kbd>                    | `vi_nmap/insert-mode-at-forward-line`       | `vi_imap` Enter insert mode at a new line after the current line    |
| <kbd>O</kbd>                    | `vi_nmap/insert-mode-at-backward-line`      | `vi_imap` Enter insert mode at a new line before the current line   |
| <kbd>R</kbd>                    | `vi_nmap/replace-mode`                      | `vi_imap` Enter replace mode                                        |
| <kbd>g R</kbd>                  | `vi_nmap/virtual-replace-mode`              | `vi_imap` Enter virtual replace mode                                |
| <kbd>g i</kbd>                  | `vi_nmap/insert-mode-at-previous-point`     | `vi_imap` Enter insert mode at the previous position                |
| <kbd>v</kbd>                    | `vi_nmap/charwise-visual-mode`              | `vi_xmap` Enter characterwise visual mode                           |
| <kbd>V</kbd>                    | `vi_nmap/linewise-visual-mode`              | `vi_xmap` Enter linewise visual mode                                |
| <kbd>C-v</kbd>, <kbd>C-q</kbd>  | `vi_nmap/blockwise-visual-mode`             | `vi_xmap` Enter blockwise visual mode                               |
| <kbd>g v</kbd>                  | `vi-command/previous-visual-area`           | `vi_xmap` Enter previous visual mode with the previous range        |
| <kbd>g h</kbd>                  | `vi_nmap/charwise-select-mode`              | `vi_smap` Enter characterwise select mode                           |
| <kbd>g H</kbd>                  | `vi_nmap/linewise-select-mode`              | `vi_smap` Enter linewise select mode                                |
| <kbd>g C-h</kbd>                | `vi_nmap/blockwise-select-mode`             | `vi_smap` Enter blockwise select mode                               |

**Linewise operation**

| Key combination     | Widget                                  | Description                                                                       |
|:-------------------:|:----------------------------------------|:----------------------------------------------------------------------------------|
| <kbd>Y</kbd>        | `vi_nmap/copy-current-line`             | Copy current line                                                                 |
| <kbd>S</kbd>        | `vi_nmap/kill-current-line-and-insert`  | Cut current line and enter insert mode                                            |
| <kbd>D</kbd>        | `vi_nmap/kill-forward-line`             | Cut the range between current position and the end of line                        |
| <kbd>C</kbd>        | `vi_nmap/kill-forward-line-and-insert`  | Cut the range between current position and the end of line and enter insert mode  |
| <kbd>J</kbd>        | `vi_nmap/connect-line-with-space`       | Join lines by spaces                                                              |
| <kbd>g J</kbd>      | `vi_nmap/connect-line`                  | Join lines                                                                        |

**Scroll**

| Key combination                   | Widget                            | Description                                       |
|:---------------------------------:|:----------------------------------|:--------------------------------------------------|
| <kbd>C-d</kbd>                    | `vi-command/forward-line-scroll`  | Move `N` lines [a half page] forward and scroll   |
| <kbd>C-e</kbd>                    | `vi-command/forward-scroll`       | Scroll forward by `N` lines [a half page]         |
| <kbd>C-u</kbd>                    | `vi-command/backward-line-scroll` | Move `N` lines [a half page] backward and scroll  |
| <kbd>C-y</kbd>                    | `vi-command/backward-scroll`      | Scroll backward by `N` lines [a half page]        |
| <kbd>C-f</kbd>, <kbd>next</kbd>   | `vi-command/pagedown`             | Move `N`[1] pages forward and scroll              |
| <kbd>C-b</kbd>, <kbd>prior</kbd>  | `vi-command/pageup`               | Move `N`[1] pages backward and scroll             |

**Characterwise operation**

| Key combination                 | Widget                                  | Description                                             |
|:-------------------------------:|:----------------------------------------|:--------------------------------------------------------|
| <kbd>~</kbd>                    | `vi_nmap/forward-char-toggle-case`      | Move `N`[1] characters forward toggling the cases       |
| <kbd>x</kbd>, <kbd>delete</kbd> | `vi_nmap/kill-forward-char`             | Delete the current character                            |
| <kbd>s</kbd>                    | `vi_nmap/kill-forward-char-and-insert`  | Delete the current character and enter insert mode      |
| <kbd>X</kbd>                    | `vi_nmap/kill-backward-char`            | Delete the previous character                           |
| <kbd>r</kbd>                    | `vi_nmap/replace-char`                  | Replace the current character                           |
| <kbd>g r</kbd>                  | `vi_nmap/virtual-replace-char`          | Replace the current character considering visual width  |

**Operation to numbers**

| Key combination| Widget              | Description                   |
|:--------------:|:--------------------|:------------------------------|
| <kbd>C-a</kbd> | `vi_nmap/increment` | Increase the number by `N`[1] |
| <kbd>C-x</kbd> | `vi_nmap/decrement` | Decrease the number by `N`[1] |

**Paste/Record/Replay registers**

| Key combination     | Widget                    | Description                         |
|:-------------------:|:--------------------------|:------------------------------------|
| <kbd>p</kbd>        | `vi_nmap/paste-after`     | Paste after the current character   |
| <kbd>P</kbd>        | `vi_nmap/paste-before`    | Paste before the current character  |
| <kbd>q {char}</kbd> | `vi_nmap/record-register` | Start/End recording a macro         |
| <kbd>@ {char}</kbd> | `vi_nmap/play-register`   | Replay a macro                      |

**Undo and redo**

| Key combination   | Widget                    | Description                 |
|:-----------------:|:--------------------------|:----------------------------|
| <kbd>.</kbd>      | `vi_nmap/repeat`          | Repeat the previous command |
| <kbd>u</kbd>      | `vi_nmap/undo`            | Undo                        |
| <kbd>C-r</kbd>    | `vi_nmap/redo`            | Redo                        |
| <kbd>U</kbd>      | `vi_nmap/revert`          | Undo all                    |

**Mark**

| Key combination     | Widget                    | Description                |
|:-------------------:|:--------------------------|:---------------------------|
| <kbd>m {char}</kbd> | `vi-command/set-mark`     | Mark the current position  |

**Redraw and show information**

| Key combination                    | Widget                                          |
|:----------------------------------:|:------------------------------------------------|
| <kbd>z t</kbd>                     | `vi_nmap/scroll-to-top-and-redraw`              |
| <kbd>z z</kbd>                     | `vi_nmap/scroll-to-center-and-redraw`           |
| <kbd>z b</kbd>                     | `vi_nmap/scroll-to-bottom-and-redraw`           |
| <kbd>z RET</kbd>, <kbd>z C-m</kbd> | `vi_nmap/scroll-to-top-non-space-and-redraw`    |
| <kbd>z +</kbd>                     | `vi_nmap/scroll-or-pagedown-and-redraw`         |
| <kbd>z -</kbd>                     | `vi_nmap/scroll-to-bottom-non-space-and-redraw` |
| <kbd>z .</kbd>                     | `vi_nmap/scroll-to-center-non-space-and-redraw` |
| <kbd>C-g</kbd>                     | `vi-command/show-line-info`                     |

**Shell operations**

| Key combination                  | Widget                                                     | Description                                                  |
|:--------------------------------:|:-----------------------------------------------------------|:-------------------------------------------------------------|
| <kbd>C-j</kbd>, <kbd>C-RET</kbd> | `accept-line`                                              | Run the command                                              |
| <kbd>C-m</kbd>, <kbd>RET</kbd>   | `accept-single-line-or vi-command/forward-first-non-space` | Run the command or insert a new line                         |
| <kbd>C-l</kbd>                   | `clear-screen`                                             | Clear screen and redraw the line                             |
| <kbd>C-d</kbd>                   | `vi-command/exit-on-empty-line`                            | Exit the shell for empty line, or the same as <kbd>C-e</kbd> |
| <kbd>K</kbd>, <kbd>f1</kbd>      | `vi_nmap/command-help`                                     | Show help of the current command                             |
| <kbd>Z Z</kbd>, <kbd>Z Q</kbd>   | `vi-command:q`                                             | Exit the shell                                               |

**Internal use**

| Key combination                 | Widget                      |
|:-------------------------------:|:----------------------------|
| <kbd>\_\_default\_\_</kbd>      | `vi-command/decompose-meta` |
| <kbd>auto_complete_enter</kbd>  | `auto-complete-enter`       |

### 6.2.3 Operator-pending mode (`vi_omap`)

| Key combination                                 | Widget                        | Description                                                      |
|:-----------------------------------------------:|:------------------------------|:-----------------------------------------------------------------|
| <kbd>C-\\ C-n</kbd>                             | `nop`                         | (Do nothing)                                                     |
| <kbd>ESC</kbd>, <kbd>C-[</kbd>, <kbd>C-c</kbd>  | `vi_omap/cancel`              | Cancel                                                           |
| <kbd>v</kbd>                                    | `vi_omap/switch-to-charwise`  | Force operand to be characterwise and toggle inclusive/exclusive |
| <kbd>V</kbd>                                    | `vi_omap/switch-to-linewise`  | Force operand to be linewise                                     |
| <kbd>C-v</kbd>, <kbd>C-q</kbd>                  | `vi_omap/switch-to-blockwise` | Force operand to be blockwise                                    |
| <kbd>\_\_default\_\_</kbd>                      | `vi_omap/__default__`         | (Internal use)                                                   |

### 6.2.4 Visual mode (`vi_xmap`)

Visual mode can be categorized into three minor modes, characterwise visual mode, linewise visual mode and blockwise visual mode.

**Switch mode**

| Key combination                                           | Widget                            | Description                                   |
|:---------------------------------------------------------:|:----------------------------------|:----------------------------------------------|
| <kbd>ESC</kbd>, <kbd>C-[</kbd>                            | `vi_xmap/exit`                    | Exit visual mode                              |
| <kbd>C-c</kbd>, <kbd>C-\\ C-n</kbd>, <kbd>C-\\ C-g</kbd>  | `vi_xmap/cancel`                  | Cancel visual mode                            |
| <kbd>v</kbd>                                              | `vi_xmap/switch-to-charwise`      | Switch to characterwise visual mode           |
| <kbd>V</kbd>                                              | `vi_xmap/switch-to-linewise`      | Switch to linewise visual mode                |
| <kbd>C-v</kbd>, <kbd>C-q</kbd>                            | `vi_xmap/switch-to-blockwise`     | Switch to blockwise visual mode               |
| <kbd>g v</kbd>                                            | `vi-command/previous-visual-area` | Restore the state of the previous visual mode |
| <kbd>C-g</kbd>                                            | `vi_xmap/switch-to-select`        | Switch to select mode                         |

**Move**

| Key combination         | Widget                        | Description                                                                                 |
|:-----------------------:|:------------------------------|:--------------------------------------------------------------------------------------------|
| <kbd>o</kbd>            | `vi_xmap/exchange-points`     | Exchange the current position and the starting position                                     |
| <kbd>O</kbd>            | `vi_xmap/exchange-boundaries` | Exchange the left and right boundaries in blockwise mode, or otherwise the same with above  |

**Copy, Paste, Insert block**

| Key combination             | Widget                            | Description                                                                                           |
|:---------------------------:|:----------------------------------|:------------------------------------------------------------------------------------------------------|
| <kbd>C</kbd>                | `vi_xmap/replace-block-lines`     | Delete the forward text until the end of line and insert (characterwise mode is treated as linewise)  |
| <kbd>D</kbd>, <kbd>X</kbd>  | `vi_xmap/delete-block-lines`      | Delete the forward text until the end of line (characterwise mode is treated as linewise)             |
| <kbd>S</kbd>, <kbd>R</kbd>  | `vi_xmap/delete-lines`            | Delete linewise                                                                                       |
| <kbd>Y</kbd>                | `vi_xmap/copy-block-or-lines`     | Copy the forward text until the end of line (characterwise mode is treated as linewise)               |
| <kbd>I</kbd>                | `vi_xmap/insert-mode`             | Insert before the selection                                                                           |
| <kbd>A</kbd>                | `vi_xmap/append-mode`             | Insert after the selection                                                                            |
| <kbd>p</kbd>                | `vi_xmap/paste-after`             | Insert after the selection and cut the content of the selection                                       |
| <kbd>P</kbd>                | `vi_xmap/paste-before`            | Insert before the selection and cut the content of the selection                                      |

**Conversion**

| Key combination             | Widget                            | Description                                           |
|:---------------------------:|:----------------------------------|:------------------------------------------------------|
| <kbd>r {char}</kbd>         | `vi_xmap/visual-replace-char`     | Replace characters in the selection                   |
| <kbd>J</kbd>                | `vi_xmap/connect-line-with-space` | Connect lines with spaces                             |
| <kbd>g J</kbd>              | `vi_xmap/connect-line`            | Connect lines                                         |
| <kbd>C-a</kbd>              | `vi_xmap/increment`               | Increase numbers in the selection by `N`[1]           |
| <kbd>C-x</kbd>              | `vi_xmap/decrement`               | Decrease numbers in the selection by `N`[1]           |
| <kbd>g C-a</kbd>            | `vi_xmap/progressive-increment`   | Increase k'th number in the selection by `N`[1]*k     |
| <kbd>g C-x</kbd>            | `vi_xmap/progressive-decrement`   | Decrease k'th number in the selection by `N`[1]*k     |

**Shell operation**

| Key combination             | Widget                 | Description                          |
|:---------------------------:|:-----------------------|:-------------------------------------|
| <kbd>f1</kbd>, <kbd>K</kbd> | `vi_xmap/command-help` | Show help of the current command     |

**Internal use**

| Key combination             | Widget                        |
|:---------------------------:|:------------------------------|
| <kbd>\_\_default\_\_</kbd>  | `vi-command/decompose-meta`   |

### 6.2.5 Select mode (`vi_smap`)

Select mode has three minor modes, characterwise select mode, linewise select mode and blockwise select mode.

**Switch mode**

| Key combination                                           | Widget                                | Description                           |
|:----------------------------------------------------------|:--------------------------------------|---------------------------------------|
| <kbd>ESC</kbd>, <kbd>C-[</kbd>                            | `vi_xmap/exit`                        | Exit select mode                      |
| <kbd>C-c</kbd>, <kbd>C-\\ C-n</kbd>, <kbd>C-\\ C-g</kbd>  | `vi_xmap/cancel`                      | Cancel select mode                    |
| <kbd>C-\\ C-n</kbd>                                       | `nop`                                 | (Do nothing)                          |
| <kbd>C-v</kbd>, <kbd>C-q</kbd>                            | `vi_xmap/switch-to-visual-blockwise`  | Switch to blockwise visual mode       |
| <kbd>C-g</kbd>                                            | `vi_xmap/switch-to-visual`            | Switch to character wise visual mode  |

**Characterwise motion**

| Key combination                                                       | Widget                                            |
|:---------------------------------------------------------------------:|:--------------------------------------------------|
| <kbd>left</kbd>                                                       | `vi_smap/@nomarked vi-command/backward-char`      |
| <kbd>right</kbd>                                                      | `vi_smap/@nomarked vi-command/forward-char`       |
| <kbd>C-?</kbd>, <kbd>DEL</kbd>, <kbd>C-h</kbd>, <kbd>BS</kbd>         | `vi_smap/@nomarked vi-command/backward-char wrap` |
| <kbd>SP</kbd>                                                         | `vi_smap/@nomarked vi-command/forward-char wrap`  |
| <kbd>S-left</kbd>                                                     | `vi-command/backward-char`                        |
| <kbd>S-right</kbd>                                                    | `vi-command/forward-char`                         |
| <kbd>S-C-?</kbd>, <kbd>S-DEL</kbd>, <kbd>S-C-h</kbd>, <kbd>S-BS</kbd> | `vi-command/backward-char wrap`                   |
| <kbd>S-SP</kbd>                                                       | `vi-command/forward-char wrap`                    |

**Wordwise motion**

| Key combination       | Widget                                        |
|:----------------------|:----------------------------------------------|
| <kbd>C-right</kbd>    | `vi_smap/@nomarked vi-command/forward-vword`  |
| <kbd>C-left</kbd>     | `vi_smap/@nomarked vi-command/backward-vword` |
| <kbd>S-C-right</kbd>  | `vi-command/forward-vword`                    |
| <kbd>S-C-left</kbd>   | `vi-command/backward-vword`                   |

**Motion to beginning/end of line**

| Key combination                     | Widget                                                  |
|:-----------------------------------:|:--------------------------------------------------------|
| <kbd>home</kbd>                     | `vi_smap/@nomarked vi-command/beginning-of-line`        |
| <kbd>end</kbd>                      | `vi_smap/@nomarked vi-command/forward-eol`              |
| <kbd>C-m</kbd>, <kbd>RET</kbd>      | `vi_smap/@nomarked vi-command/forward-first-non-space`  |
| <kbd>S-home</kbd>                   | `vi-command/beginning-of-line`                          |
| <kbd>S-end</kbd>                    | `vi-command/forward-eol`                                |
| <kbd>S-C-m</kbd>, <kbd>S-RET</kbd>  | `vi-command/forward-first-non-space`                    |

**Linewise motion**

| Key combination                                       | Widget                                        |
|:------------------------------------------------------|:----------------------------------------------|
| <kbd>down</kbd>, <kbd>C-n</kbd>, <kbd>C-j</kbd>       | `vi_smap/@nomarked vi-command/forward-line`   |
| <kbd>up</kbd>, <kbd>C-p</kbd>                         | `vi_smap/@nomarked vi-command/backward-line`  |
| <kbd>C-home</kbd>                                     | `vi_smap/@nomarked vi-command/nth-line`       |
| <kbd>C-end</kbd>                                      | `vi_smap/@nomarked vi-command/last-line`      |
| <kbd>S-down</kbd>, <kbd>S-C-n</kbd>, <kbd>S-C-j</kbd> | `vi-command/forward-line`                     |
| <kbd>S-up</kbd>, <kbd>S-C-p</kbd>                     | `vi-command/backward-line`                    |
| <kbd>S-C-home</kbd>                                   | `vi-command/nth-line`                         |
| <kbd>S-C-end</kbd>                                    | `vi-command/last-line`                        |

**Edit**

| Key combination                                                                  | Widget                  | Description                                    |
|:---------------------------------------------------------------------------------|:------------------------|------------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>                                                       | `vi_smap/self-insert`   | Delete the selection and insert the character  |
| <kbd>delete</kbd>, <kbd>C-?</kbd>, <kbd>DEL</kbd>, <kbd>C-h</kbd>, <kbd>BS</kbd> | `vi-command/operator d` | Delete the selection                           |
| <kbd>C-a</kbd>                                                                   | `vi_xmap/increment`     | Increment number in the selection              |
| <kbd>C-x</kbd>                                                                   | `vi_xmap/decrement`     | Decrement number in the selection              |

**Shell operation**

| Key combination             | Widget                        | Description                       |
|:----------------------------|:------------------------------|:----------------------------------|
| <kbd>f1</kbd>               | `vi_xmap/command-help`        | Show help of the current command  |

**Internal use**

| Key combination             | Widget                        |
|:----------------------------|:------------------------------|
| <kbd>\_\_default\_\_</kbd>  | `vi-command/decompose-meta`   |

## 6.3 Setting Vim editing mode<a id="sec-vim-mode-settings" href="#user-content-sec-vim-mode-settings">†</a>

The settings for Vim editing mode can be performed through the hook `keymap_vi_load`.

```bash
# blerc (Example)

function my/vim-load-hook {
  bleopt keymap_vi_mode_string_nmap=$'\e[1m-- NORMAL --\e[m'
  source "$_ble_base/lib/vim-surround.sh"
}

blehook/eval-after-load keymap_vi my/vim-load-hook
# ble-0.3 and before
# ble/array#push _ble_keymap_vi_load_hook my/vim-load-hook
```

### 6.3.1 Setting `ble-bind -m vi_?map --cursor VALUE` (Empty/Integer) (v0.2)<sup><a id="bleopt-keymap_vi_cmap_cursor" href="#user-content-bleopt-keymap_vi_cmap_cursor">†</a></sup><sup><a id="bleopt-keymap_vi_imap_cursor" href="#user-content-bleopt-keymap_vi_imap_cursor">†</a></sup><sup><a id="bleopt-keymap_vi_nmap_cursor" href="#user-content-bleopt-keymap_vi_nmap_cursor">†</a></sup><sup><a id="bleopt-keymap_vi_omap_cursor" href="#user-content-bleopt-keymap_vi_omap_cursor">†</a></sup><sup><a id="bleopt-keymap_vi_smap_cursor" href="#user-content-bleopt-keymap_vi_smap_cursor">†</a></sup><sup><a id="bleopt-keymap_vi_xmap_cursor" href="#user-content-bleopt-keymap_vi_xmap_cursor">†</a></sup>

These options control the cursor shapes for the corresponding modes.
The value has the same meaning with the bleopt variable `term_cursor_external`.

**The options `keymap_vi_?map_cursor` have been taken over by the setting `ble-bind -m KEYMAP --cursor CODE`.
Please also check [`ble-bind`](Manual-§3-Key-Binding#user-content-fn-ble-bind).**

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
ble-bind -m vi_cmap --cursor ''
ble-bind -m vi_imap --cursor ''
ble-bind -m vi_nmap --cursor ''
ble-bind -m vi_omap --cursor ''
ble-bind -m vi_smap --cursor ''
ble-bind -m vi_xmap --cursor ''
# Until ble-0.3
bleopt keymap_vi_cmap_cursor=
bleopt keymap_vi_imap_cursor=
bleopt keymap_vi_nmap_cursor=
bleopt keymap_vi_omap_cursor=
bleopt keymap_vi_smap_cursor=
bleopt keymap_vi_xmap_cursor=

# Example
ble-bind -m vi_cmap --cursor 0
ble-bind -m vi_imap --cursor 5
ble-bind -m vi_nmap --cursor 2
ble-bind -m vi_omap --cursor 4
ble-bind -m vi_smap --cursor 2
ble-bind -m vi_xmap --cursor 2
```

### 6.3.2 Bleopt `term_vi_?map` (v0.2)<sup><a id="bleopt-term_vi_cmap" href="#user-content-bleopt-term_vi_cmap">†</a></sup><sup><a id="bleopt-term_vi_imap" href="#user-content-bleopt-term_vi_imap">†</a></sup><sup><a id="bleopt-term_vi_nmap" href="#user-content-bleopt-term_vi_nmap">†</a></sup><sup><a id="bleopt-term_vi_omap" href="#user-content-bleopt-term_vi_omap">†</a></sup><sup><a id="bleopt-term_vi_smap" href="#user-content-bleopt-term_vi_smap">†</a></sup><sup><a id="bleopt-term_vi_xmap" href="#user-content-bleopt-term_vi_xmap">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt term_vi_cmap=
bleopt term_vi_imap=
bleopt term_vi_nmap=
bleopt term_vi_omap=
bleopt term_vi_smap=
bleopt term_vi_xmap=
```

These options specify the escape sequences which should be sent to the terminal when `ble.sh` enters the corresponding mode

### 6.3.3 Bleopt `keymap_vi_keymodel` (v0.2)<sup><a id="bleopt-keymap_vi_keymodel" href="#user-content-bleopt-keymap_vi_keymodel">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_keymodel=
```

This option controls the behavior of motion in select mode.
The value is a list of words separated by commas.
When the word `stopsel` is contained in this option,
`ble.sh` exits the select mode with a motion in select mode.

### 6.3.4 Bleopt `keymap_vi_macro_depth` (v0.2)<sup><a id="bleopt-keymap_vi_macro_depth" href="#user-content-bleopt-keymap_vi_macro_depth">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_macro_depth=64
```

This option sets the upper limit of the maximal depth of recurrence of replaying keyboard macros.

### 6.3.5 Bleopt `keymap_vi_mode_update_prompt` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-keymap_vi_mode_update_prompt" href="#user-content-bleopt-keymap_vi_mode_update_prompt">†</a></sup>

This option specifies that the prompt should be recalculated on the mode change.
When this option has a non-empty value, the prompt will be recalculated.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_mode_update_prompt=
```

### 6.3.6 Bleopt `prompt_vi_mode_indicator` (Prompt string) (v0.4)<sup><a id="bleopt-prompt_vi_mode_indicator" href="#user-content-bleopt-prompt_vi_mode_indicator">†</a></sup>

This option specifies the content of the mode indicator shown in the information line as a prompt sequence.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt prompt_vi_mode_indicator='\q{keymap:vi/mode-indicator}'
```

### 6.3.7 Prompt sequence `\q{keymap:vi/mode-indicator}` (v0.4)<sup><a id="backslash-keymap-vi-mode-indicator" href="#user-content-backslash-keymap-vi-mode-indicator">†</a></sup>

This is expanded to the Vim mode names.

```
\q{keymap:vi/mode-indicator}  # Example result: -- INSERT --
```

### 6.3.8 Bleopt `keymap_vi_mode_show` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-keymap_vi_mode_show" href="#user-content-bleopt-keymap_vi_mode_show">†</a></sup>

This option controls if the mode indicator is shown by `\q{keymap:vi/mode-indicator}`.
When this option has a non-empty value, `\q{keymap:vi/mode-indicator}` is expanded to an empty string.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_mode_show=1
```

### 6.3.9 Bleopt `keymap_vi_mode_name_*` (v0.4)<sup><a id="bleopt-keymap_vi_mode_name_insert" href="#user-content-bleopt-keymap_vi_mode_name_insert">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_replace" href="#user-content-bleopt-keymap_vi_mode_name_replace">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_vreplace" href="#user-content-bleopt-keymap_vi_mode_name_vreplace">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_visual" href="#user-content-bleopt-keymap_vi_mode_name_visual">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_select" href="#user-content-bleopt-keymap_vi_mode_name_select">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_linewise" href="#user-content-bleopt-keymap_vi_mode_name_linewise">†</a></sup><sup><a id="bleopt-keymap_vi_mode_name_blockwise" href="#user-content-bleopt-keymap_vi_mode_name_blockwise">†</a></sup>

These options sets the name of modes used by `\q{keymap:vi/mode-indicator}`.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_mode_name_insert='INSERT'
bleopt keymap_vi_mode_name_replace='REPLACE'
bleopt keymap_vi_mode_name_vreplace='VREPLACE'
bleopt keymap_vi_mode_name_visual='VISUAL'
bleopt keymap_vi_mode_name_select='SELECT'
bleopt keymap_vi_mode_name_linewise='LINE'
bleopt keymap_vi_mode_name_blockwise='BLOCK'

# example (Japanese mode names)
bleopt keymap_vi_mode_name_{insert=挿入,replace=置換,vreplace=仮想置換}
bleopt keymap_vi_mode_name_{visual=ビジュアル,select=選択}
bleopt keymap_vi_mode_name_{linewise=行,blockwise=矩形}
```

### 6.3.10 Bleopt `keymap_vi_mode_string_nmap` (v0.2)<sup><a id="bleopt-keymap_vi_mode_string_nmap" href="#user-content-bleopt-keymap_vi_mode_string_nmap">†</a></sup>

This option specifies the string used by `\q{keymap:vi/mode-indicator}` in the normal mode.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_mode_string_nmap=$'\e[1m~\e[m' # ble-0.4
bleopt keymap_vi_nmap_name=$'\e[1m~\e[m'        # ble-0.2 (obsolete)
```

For example, if you want to show an explicit name of the mode like in other modes, please use the following setting:

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

bleopt keymap_vi_mode_string_nmap=$'\e[1m-- NORMAL --\e[m'
```

If you do not want to show anything in normal mode, please use the following setting:

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

bleopt keymap_vi_mode_string_nmap=
```

### 6.3.11 Bleopt `keymap_vi_operatorfunc` (v0.2)<sup><a id="bleopt-keymap_vi_operatorfunc" href="#user-content-bleopt-keymap_vi_operatorfunc">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_operatorfunc=
```

This option specifies the operator name when the user input `g@`  in normal mode.
The function `ble/keymap:vi/operator:$value`, where `$value` is the value of this setting,
is used as the implementation of the operator.

### 6.3.12 Bleopt `keymap_vi_search_match_current` (Empty/Non-empty) (v0.2)<sup><a id="bleopt-keymap_vi_search_match_current" href="#user-content-bleopt-keymap_vi_search_match_current">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_search_match_current=
```

When this option has a non-empty value,
<kbd>/</kbd>, <kbd>?</kbd>, <kbd>n</kbd>, <kbd>N</kbd> search the word on the current position.
When this option has the empty value, these keys follows the behavior of `vim`.

### 6.3.13 Bleopt `keymap_vi_imap_undo` (v0.3)<sup><a id="bleopt-keymap_vi_imap_undo" href="#user-content-bleopt-keymap_vi_imap_undo">†</a></sup>

This option controls the frequency of recording `undo`.
When the value `more` is specified, `undo` will be recorded for various operations in `vi_imap`.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

# default
bleopt keymap_vi_imap_undo=

# Example
bleopt keymap_vi_imap_undo=more
```

## 6.4 Module `lib/vim-surround`<sup><a id="module-vim-surround" href="#user-content-module-vim-surround">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

ble-import lib/vim-surround
```

### 6.4.1 Bleopt `vim_surround_omap_bind` (Empty/Non-empty)<sup><a id="bleopt-vim_surround_omap_bind" href="#user-content-bleopt-vim_surround_omap_bind">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-surround"

# default
bleopt vim_surround_omap_bind=1
```

When this option has the empty value, it registers bindings for vim-surround directly to `vi_nmap`.
When this option has a non-empty value,
first it enters operator-pending mode by <kbd>y</kbd>, <kbd>d</kbd> and <kbd>c</kbd>,
and <kbd>s</kbd> and <kbd>S</kbd> in operator-pending mode perform vim-surround operations.

### 6.4.2 Bleopt `vim_surround_$INTEGER`, `vim_surround_?` (v0.2)<sup><a id="bleopt-vim_surround_integer" href="#user-content-bleopt-vim_surround_integer">†</a></sup><sup><a id="bleopt-vim_surround_char" href="#user-content-bleopt-vim_surround_char">†</a></sup>

This option sets up the enclosing strings corresponding to the specified character.
The form `vim_surround_$INTEGER` sets up the enclosing strings for the character specified by Unicode `$INTEGER`.
The other form `vim_surround_?` sets up the enclosing strings for the character `?` directly.
When the value contains CR (`$'\r'`), the left hand side of the first CR is regarded as the left enclosing string,
and the right hand side is regarded as the right enclosing string.
When the value does not contain CR, the value is used as a common string for the left and right enclosing string.

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-surround"

# default
bleopt vim_surround_45:=$'$(\r)'
bleopt vim_surround_61:=$'$((\r))'
bleopt vim_surround_Q:=\"
bleopt vim_surround_q:=\'
```

## 6.5 Module `lib/vim-arpeggio`<sup><a id="module-vim-arpeggio" href="#user-content-module-vim-arpeggio">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

ble-import lib/vim-arpeggio
```

### 6.5.1 Bleopt `vim_arpeggio_timeoutlen` (Integer)<sup><a id="bleopt-vim_arpeggio_timeoutlen" href="#user-content-bleopt-vim_arpeggio_timeoutlen">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-arpeggio"

# default
bleopt vim_arpeggio_timeoutlen=40
```

This option specifies the timeout which are used for `ble/lib/vim-arpeggio.sh/bind` in the unit of millisecond.

### 6.5.2 Function `ble/lib/vim-arpeggio.sh/bind`<sup><a id="fn-ble_lib_vim_arpeggio_sh_bind" href="#user-content-fn-ble_lib_vim_arpeggio_sh_bind">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-arpeggio"

# Usage
ble/lib/vim-arpeggio.sh/bind [-m KEYMAP] -[fxcs@] KEYS COMMAND
```

`KEYS` specifies the key combination: two characters followed by zero or modifiers such as `C-S-M-A-s-H-`.
For example, when `jk` is specified for `KEYS`, it sets up the binding for the keys <kbd>j</kbd> and <kbd>k</kbd> pressed simultaneously.
For another example, when `C-df` is specified for `KEYS`, it sets up the binding for the keys <kbd>C-d</kbd> and <kbd>C-f</kbd> pressed simultaneously.

## 6.6 Module `lib/vim-airline` (v0.4)<sup><a id="module-vim-airline" href="#user-content-module-vim-airline">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load

ble-import lib/vim-airline
```

### 6.6.1 Bleopt `vim_airline_theme` (Enumerate) (v0.4)<sup><a id="bleopt-vim_airline_theme" href="#user-content-bleopt-vim_airline_theme">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-airline"

# default
bleopt vim_airline_theme=dark
```

This option specifies the theme for the airline.
Please find the files `contrib/airline/*.bash` for the available theme names.

### 6.6.2 Bleopt `vim_airline_section_?` (Prompt string) (v0.4)<sup><a id="bleopt-vim_airline_section_?" href="#user-content-bleopt-vim_airline_section_?">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-airline"

# default
bleopt vim_airline_section_a='\e[1m\q{lib/vim-airline/mode}'
bleopt vim_airline_section_b='\q{lib/vim-airline/gitstatus}'
bleopt vim_airline_section_c='\w'
bleopt vim_airline_section_x='bash'
bleopt vim_airline_section_y='$_ble_util_locale_encoding[unix]'
bleopt vim_airline_section_z=' \q{history-percentile} \e[1m!\q{history-index}/\!\e[22m \q{position}'
```

These options specify the contents of corresponding sections in the airline.
Sections are named `a`, `b`, `c`, `x`, `y`, and `z` from left to right.

### 6.6.3 Bleopt `vim_airline_{left,right}{,_alt}_sep` (v0.4)<sup><a id="bleopt-vim_airline_left_sep" href="#user-content-bleopt-vim_airline_left_sep">†</a></sup><sup><a id="bleopt-vim_airline_left_alt_sep" href="#user-content-bleopt-vim_airline_left_alt_sep">†</a></sup><sup><a id="bleopt-vim_airline_right_sep" href="#user-content-bleopt-vim_airline_right_sep">†</a></sup><sup><a id="bleopt-vim_airline_right_alt_sep" href="#user-content-bleopt-vim_airline_right_alt_sep">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-airline"

# default
bleopt vim_airline_left_sep=$'\uE0B0'
bleopt vim_airline_left_alt_sep=$'\uE0B1'
bleopt vim_airline_right_sep=$'\uE0B2'
bleopt vim_airline_right_alt_sep=$'\uE0B3'
```

These options specify the separater characters on the section boundaries.
The options whose name contain `left` and `right` specify the separaters between the sections `a`-`c` and sections `c`-`z`, respectively.
If the sections around the boundary have the same background colors, the separaters specified by the option whose name contains `sep` is used.
Otherwise, the option whose name does not contain `sep` is used.

### 6.6.4 Bleopt `vim_airline_symbol_branch` (v0.4)<sup><a id="bleopt-vim_airline_symbol_branch" href="#user-content-bleopt-vim_airline_symbol_branch">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-airline"

# default
bleopt vim_airline_symbol_branch=$'\uE0A0'
```

This option specifies the character placed before the branch name.

### 6.6.5 Bleopt `vim_airline_symbol_dirty` (v0.4)<sup><a id="bleopt-vim_airline_symbol_dirty" href="#user-content-bleopt-vim_airline_symbol_dirty">†</a></sup>

[ Note: Please specify the following settings through the hook `keymap_vi_load`.
See [the code example at the section beginning](#user-content-sec-vim-mode-settings). ]

```bash
# hook:keymap_vi_load after importing "lib/vim-airline"

# default
bleopt vim_airline_symbol_dirty=$'\u26A1'
```

This option specifies the character placed after the branch name when the repository is in a dirty state.

### 6.6.6 Face `vim_airline_{a,b,c,x,y,z,error,term,warning}{,_normal,_insert,_replace,_visual,_commandline,_inactive}{,_modified}` (v0.4)<sup><a id="face-vim_airline_*" href="#user-content-face-vim_airline_*">†</a></sup>

```bash
# default
ble-face -s vim_airline_a       fg=17,bg=45
ble-face -s vim_airline_b       fg=231,bg=27
ble-face -s vim_airline_c       fg=231,bg=18
ble-face -s vim_airline_x       ref:vim_airline_c
ble-face -s vim_airline_y       ref:vim_airline_b
ble-face -s vim_airline_z       ref:vim_airline_a
ble-face -s vim_airline_error   fg=16,bg=88
ble-face -s vim_airline_term    fg=158,bg=234
ble-face -s vim_airline_warning fg=16,bg=166
```

These faces specify the graphics settings for different states of sections.

----
[ [[日本語|説明書-§6-Vim]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| **§6 Vim**
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]
