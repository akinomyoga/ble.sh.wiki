[ [[日本語|説明書-§6-Vim]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| **§6 Vim**
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]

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

**Motion to corresonding brackets**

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

| Key combination     | Widget                      |
|:-------------------:|:----------------------------|
| <kbd>i {char}</kbd> | `vi-command/text-object`    |
| <kbd>a {char}</kbd> | `vi-command/text-object`    |


| `{char}`                                  | Description                               |
|:-----------------------------------------:|:------------------------------------------|
| <kbd>w</kbd>                              | Word (characters of the same kind)        |
| <kbd>W</kbd>                              | Word (non-space characters)               |
| <kbd>"</kbd>                              | Range enclosed by double quotations       |
| <kbd>'</kbd>                              | Range enclosed by single quotations       |
| <kbd>`</kbd>                              | Range enclosed by back quotations         |
| <kbd>(</kbd>, <kbd>)</kbd>, <kbd>b</kbd>  | Range enclosed by parens (..)             |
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
The key bindings of insert mode is the same as the one described in [[§4 Edit|Manual-§4-Editing]] exept for the following ones.

**Switch mode**

| Key combination                   | Widget                                      | Description                                       |
|:---------------------------------:|:--------------------------------------------|:--------------------------------------------------|
| <kbd>insert</kbd>                 | `vi_imap/overwrite-mode`                    | Switch to replace mode                            |
| <kbd>ESC</kbd>, <kbd>C-[</kbd>    | `vi_imap/normal-mode`                       | Switch to normal mode                             |
| <kbd>C-c</kbd>                    | `vi_imap/normal-mode-without-insert-leave`  | Switch to normal mode (without special operation) |
| <kbd>C-o</kbd>                    | `vi_imap/single-command-mode`               | Enter to insert-normal mode                       |

**Edit**

| Key combination| Widget                         | Description                        |
|:---------------|:-------------------------------|:-----------------------------------|
| <kbd>C-w</kbd> | `vi_imap/delete-backward-word` | Remove a word                      |
| <kbd>SP</kbd>  | `magic-space`                  | Insert space after some expansions |

**Shell operations**

| Key combination                                 | Widget                                            | Description                                |
|:-----------------------------------------------:|:--------------------------------------------------|:-------------------------------------------|
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                | `accept-line`                                     | Run command                                |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                  | `vi_imap/accept-single-line-or vi_imap/newline`   | Run command or insert a new line           |
| <kbd>C-g</kbd>, <kbd>C-\\</kbd>, <kbd>C-^</kbd> | `bell`                                            | Ring bell and cancel the current operation |
| <kbd>C-l</kbd>                                  | `clear-screen`                                    | Clera screen and redraw the line           |
| <kbd>f1</kbd>                                   | `command-help`                                    | Show help of the current command           |
| <kbd>C-x C-v</kbd>                              | `display-shell-version`                           | Show the shell version                     |
| <kbd>C-x C-e</kbd>                              | `edit-and-execute-command`                        | Edit command in the editor and run         |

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
| <kbd>X</kbd>                    | `vi_nmap/kill-backward-char`            | Dlete the previous character                            |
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

| Key combination                   | Widget                                                                | Description                                                   |
|:---------------------------------:|:----------------------------------------------------------------------|:--------------------------------------------------------------|
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>  | `vi-command/accept-line`                                              | Run the command                                               |
| <kbd>C-m</kbd>, <kbd>RET</kbd>    | `vi-command/accept-single-line-or vi-command/forward-first-non-space` | Run the command or insert a new line                          |
| <kbd>C-l</kbd>                    | `clear-screen`                                                        | Clear screen and redraw the line                              |
| <kbd>C-d</kbd>                    | `vi-command/exit-on-empty-line`                                       | Exit the shell for empty line, or the same as <kbd>C-e</kbd>  |
| <kbd>K</kbd>, <kbd>f1</kbd>       | `vi_nmap/command-help`                                                | Show help of the current command                              |
| <kbd>Z Z</kbd>, <kbd>Z Q</kbd>    | `vi-command:q`                                                        | Exit the shell                                                |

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

## 6.3 Setting Vim editing mode

Vim 編集モードの設定は hook `keymap_vi_load` 経由で実行する必要があります。

```bash
# blerc (例)

function my/vim-load-hook {
  bleopt keymap_vi_nmap_name:=$'\e[1m-- NORMAL --\e[m'
  source "$_ble_base/lib/vim-surround.sh"
}

blehook/eval-after-load keymap_vi my/vim-load-hook
# ble-0.3以前
# ble/array#push _ble_keymap_vi_load_hook my/vim-load-hook
```

### 6.3.1 設定変数 `keymap_vi_?map_cursor` (空/整数) (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_cmap_cursor=
bleopt keymap_vi_imap_cursor=
bleopt keymap_vi_nmap_cursor=
bleopt keymap_vi_omap_cursor=
bleopt keymap_vi_smap_cursor=
bleopt keymap_vi_xmap_cursor=

# 設定例
bleopt keymap_vi_cmap_cursor=0
bleopt keymap_vi_imap_cursor=5
bleopt keymap_vi_nmap_cursor=2
bleopt keymap_vi_omap_cursor=4
bleopt keymap_vi_smap_cursor=2
bleopt keymap_vi_xmap_cursor=2
```

これらの設定変数は各モードにおけるカーソルの形状を制御します。
設定変数 `term_cursor_external` と同様の指定方法です。

### 6.3.2  設定変数 `term_vi_?map` (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt term_vi_cmap=
bleopt term_vi_imap=
bleopt term_vi_nmap=
bleopt term_vi_omap=
bleopt term_vi_smap=
bleopt term_vi_xmap=
```

これらの設定変数は各モードに入った時に端末に送信するシーケンスを設定します。

### 6.3.3 設定変数 `keymap_vi_keymodel` (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_keymodel=
```

選択モードにおける移動コマンドの振る舞いを制御します。
カンマ区切りの単語のリストです。
単語 `stopsel` が含まれている時、
選択モードの移動コマンドで選択モードを抜けます。

### 6.3.4 設定変数 `keymap_vi_macro_depth` (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_macro_depth=64
```

キーボードマクロ再生の再帰の深さの上限を指定します。

### 6.3.5 設定変数 `keymap_vi_nmap_name` (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_nmap_name=$'\e[1m~\e[m'
```

ノーマルモードで編集文字列下部に表示する文字列を指定します。
例えば、他のモードと同様に明示的にモード名を表示するには以下の様にします。

```bash
# hook:keymap_vi_load

bleopt keymap_vi_nmap_name=
```

または、ノーマルモードではモード名を表示しないという場合には以下の様にします。

```bash
# hook:keymap_vi_load

bleopt keymap_vi_nmap_name=
```

### 6.3.6 設定変数 `keymap_vi_operatorfunc` (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_operatorfunc=
```

オペレータ `g@` で呼び出すオペレータ名を指定します。
関数 `ble/keymap:vi/operator:$value` (`$value` はこの変数に指定された値)
がオペレータの実装として使用されます。

### 6.3.7 設定変数 `keymap_vi_search_match_current` (空/非空) (v0.2)

```bash
# hook:keymap_vi_load

# 既定値
bleopt keymap_vi_search_match_current=
```

非空文字列が設定されている時 <kbd>/</kbd>, <kbd>?</kbd>, <kbd>n</kbd>, <kbd>N</kbd> で
現在のカーソルの下にある単語に一致します。
空文字列が設定されている時は `vim` の振る舞いに倣います。

### 6.3.8 設定変数 `keymap_vi_imap_undo` (v0.3)

`undo` を記録する頻度を制御します。`more` を設定すると `vi_imap` に於ける様々な動作の折に `undo` を記録します。

```bash
# 既定値
bleopt keymap_vi_imap_undo=

# 設定例
bleopt keymap_vi_imap_undo=more
```

## 6.4 `lib/vim-surround.sh` の設定

```bash
# hook:keymap_vi_load

source "$_ble_base/lib/vim-surround.sh"
```

### 6.4.1 設定変数 `vim_surround_omap_bind` (空/非空)

```bash
# hook:keymap_vi_load after source of "vim-surround.sh"

# 既定値
bleopt vim_surround_omap_bind=1
```

空文字列の時、`vi_nmap` で直接に各種のオペレータを束縛します。
非空文字列の時、
取り敢えず <kbd>y</kbd>, <kbd>d</kbd>, <kbd>c</kbd> に於いてオペレータ待機モードに入り、
オペレータ待機モードの <kbd>s</kbd>, <kbd>S</kbd> で各オペレータに委譲を行います。

### 6.4.2 設定変数 `vim_surround_整数`, `vim_surround_?` (v0.2)

指定した文字に対応する囲み文字列を設定します。
`vim_surround_整数` の形式の設定では整数で指定される文字コードの文字に対する設定になります。
それ以外の `vim_surround_?` の形式を用いる時、文字 `?` に対する設定になります。
設定値が CR (`$'\r'`) を含む時、最初の CR より前の部分が左囲み文字列として使われ、
最初の CR より後の部分が右囲み文字列として使われます。
設定値が CR を含まない時、その設定値がそのまま左右の共通の囲み文字列として使われます。

```bash
# hook:keymap_vi_load after source of "vim-surround.sh"

# 既定値
bleopt vim_surround_45:=$'$(\r)'
bleopt vim_surround_61:=$'$((\r))'
bleopt vim_surround_Q:=\"
bleopt vim_surround_q:=\'
```

## 6.5 `lib/vim-arpeggio.sh` の設定

```bash
# hook:keymap_vi_load

source "$_ble_base/lib/vim-arpeggio.sh"
```

### 6.5.1 設定変数 `vim_arpeggio_timeoutlen` 整数

```bash
# hook:keymap_vi_load after source of "vim-arpeggio.sh"

# 既定値
bleopt vim_arpeggio_timeoutlen=40
```

以降の `ble/lib/vim-arpeggio.sh/bind` の際に使用する timeout (単位: ミリ秒) を指定します。

### 6.5.2 関数 `ble/lib/vim-arpeggio.sh/bind`

```bash
# hook:keymap_vi_load after source of "vim-arpeggio.sh"

# 使用法
ble/lib/vim-arpeggio.sh/bind [-m KEYMAP] -[fxcs@] KEYS COMMAND
```

`KEYS` にはキーの組み合わせを指定します。`C-S-M-A-s-H-` 等の修飾子とキー二文字の組み合わせです。
例えば `KEYS` に `jk` を指定した場合は <kbd>j</kbd> と <kbd>k</kbd> の二つのキーを同時に押した時の束縛を設定します。
また `KEYS` に `C-df` を指定した場合は <kbd>C-d</kbd> と <kbd>C-f</kbd> を同時に入力した時の束縛を設定します。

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
