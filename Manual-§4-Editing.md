[ [[日本語|説明書-§4-編集]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| **§4 Edit**
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]

# 4. Command-line editing

## 4.1 Insertion

| Key combination                             | Widget            | Description                                 |
|:-------------------------------------------:|:------------------|:--------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>                  | `self-insert`     | Insert the character                        |
| <kbd>M-C-m</kbd>, <kbd>M-RET</kbd> (Emacs)  | `newline`         | Insert a newline                            |
| <kbd>C-q</kbd>, <kbd>C-v</kbd>              | `quoted-insert`   | Insert the next character before key decode |
| <kbd>insert</kbd>                           | `overwrite-mode`  | Toggle insert and overwrite mode            |
| <kbd>paste_begin</kbd>                      | `bracketed-paste` | Start Bracketed Paste Mode                  |
| <kbd>\_\_batch\_char\_\_</kbd>              | `batch-insert`    | Insert characters in a batch                |

## 4.2 Selection

現在位置の他にマークと呼ばれる位置が管理されます。
選択状態にある時、選択範囲はマークと現在位置の間の文字列と解釈されます。

| Key combination                                                               | Widget                      | Description                                     |
|:-----------------------------------------------------------------------------:|:----------------------------|:------------------------------------------------|
| <kbd>C-@</kbd>, <kbd>C-SP</kbd>, <kbd>NUL</kbd> <br/> <kbd>M-SP</kbd> (Emacs) | `set-mark`                  | Set a mark and start selection                  |
| <kbd>C-x C-x</kbd>                                                            | `exchange-point-and-mark`   | Exchange the current position and the mark      |
| <kbd>C-w</kbd>                                                                | `kill-region-or kill-uword` | Cut the current selection or uword (see below)  |
| <kbd>M-w</kbd> (Emacs)                                                        | `copy-region-or copy-uword` | Copy the current selection or uword (see below) |
| <kbd>C-y</kbd>                                                                | `yank`                      | Paste                                           |

## 4.3 Characterwise movement and operation

| Key combination                                               | Widget                                  | Description                                             |
|:-------------------------------------------------------------:|:----------------------------------------|:--------------------------------------------------------|
| <kbd>C-f</kbd>, <kbd>right</kbd>                              | `@nomarked forward-char`                | Go to the next characater                               |
| <kbd>C-b</kbd>, <kbd>left</kbd>                               | `@nomarked backward-char`               | Go to the previous character                            |
| <kbd>S-C-f</kbd>, <kbd>S-right</kbd>                          | `@marked forward-char`                  | Go to the next characater with selection                |
| <kbd>S-C-b</kbd>, <kbd>S-left</kbd>                           | `@marked backward-char`                 | Go to the previous character with selection             |
| <kbd>C-d</kbd>, <kbd>delete</kbd>                             | `delete-region-or delete-forward-char`  | Delete the current selection or the next character      |
| <kbd>C-?</kbd>, <kbd>DEL</kbd>, <kbd>C-h</kbd>, <kbd>BS</kbd> | `delete-region-or delete-backward-char` | Delete the current selection or the previous character  |
| <kbd>C-t</kbd>                                                | `transpose-chars`                       | Exchange the next and previous characters               |
| <kbd>C-]</kbd> (Emacs)                                        | `character-search-forward`              | Search a character forward                              |
| <kbd>M-C-]</kbd> (Emacs)                                      | `character-search-backward`             | Search a character backward                             |

## 4.4 Wordwise movement and operation

`ble.sh` には5種類の単語があります。
`eword` はアルファベット・数字からなる英単語です。
`cword` は C の単語で、アルファベット・数字・アンダースコアからなる文字列です。
`uword` は Unix 単語で、シェル変数 `IFS` に含まれる文字 (または空白類) で区切られる文字列です。
`sword` はシェル単語で、空白類またはシェルの特殊文字で区切られる文字列です。
`fword` はファイル名で、シェル変数 `IFS` に含まれる文字 (または空白類) またはスラッシュ `/` で区切られる文字列です。

以下は既定で割り当てられている `cword` 単位の操作です。

| Key combination                                                     | Widget                     | Description                                            |
|:-------------------------------------------------------------------:|:---------------------------|:-------------------------------------------------------|
| <kbd>C-right</kbd> <br/> <kbd>M-f</kbd> (Emacs)                     | `@nomarked forward-cword`  | Go to the beginning of the next `cword`                |
| <kbd>C-left</kbd>  <br/> <kbd>M-b</kbd> (Emacs)                     | `@nomarked backward-cword` | Go to the end of the previous `cword`                  |
| <kbd>S-C-right</kbd> <br/> <kbd>M-S-f</kbd>, <kbd>M-F</kbd> (Emacs) | `@marked forward-cword`    | Go to the beginning of the next `cword` with selection |
| <kbd>S-C-left</kbd>  <br/> <kbd>M-S-b</kbd>, <kbd>M-B</kbd> (Emacs) | `@marked backward-cword`   | Go to the end of the previous `cword` with selection   |
| <kbd>M-d</kbd> (Emacs)                                              | `kill-forward-cword`       | Cut the next `cword`                                   |
| <kbd>M-h</kbd> (Emacs)                                              | `kill-backward-cword`      | Cut the previous `cword`                               |
| <kbd>C-delete</kbd>                                                 | `delete-forward-cword`     | Delete the next `cword`                                |
| <kbd>C-_</kbd>, <kbd>C-DEL</kbd>, <kbd>C-BS</kbd>                   | `delete-backward-cword`    | Delete the previous `cword`                            |

以下は既定で割り当てられている `sword` 単位の操作です。

| Key combination                                                               | Widget                      | Description                                             |
|:-----------------------------------------------------------------------------:|:----------------------------|:--------------------------------------------------------|
| <kbd>M-right</kbd> (Emacs)                                                    | `@nomarked forward-sword`   | Go to the beginning of the next `cword`                 |
| <kbd>M-left</kbd>  (Emacs)                                                    | `@nomarked backward-sword`  | Go to the end of the previous `cword`                   |
| <kbd>M-S-right</kbd> (Emacs)                                                  | `@marked forward-sword`     | Go to the beginning of the next `cword` with selection  |
| <kbd>M-S-left</kbd>  (Emacs)                                                  | `@marked backward-sword`    | Go to the end of the previous `cword` with selection    |
| <kbd>M-delete</kbd> (Emacs)                                                   | `copy-forward-sword`        | Copy the next `cword`                                   |
| <kbd>M-C-?</kbd>, <kbd>M-DEL</kbd>, <kbd>M-C-h</kbd>, <kbd>M-BS</kbd> (Emacs) | `copy-backward-sword`       | Copy the previous `cword`                               |

以下は `eword` 単位の操作です。

| Key combination        | Widget             | Description                                             |
|:----------------------:|:-------------------|:--------------------------------------------------------|
| <kbd>M-c</kbd> (Emacs) | `capitalize-eword` | Capitalize until the end of the next `eword`            |
| <kbd>M-l</kbd> (Emacs) | `downcase-eword`   | Convert to lowercase until the end of the next `eword`  |
| <kbd>M-u</kbd> (Emacs) | `upcase-eword`     | Convert to uppercase until the end of the next `eword`  |

他に空白に対する操作もあります。

| Key combination         | Widget                    | Description                               |
|:-----------------------:|:--------------------------|:------------------------------------------|
| <kbd>M-\\</kbd> (Emacs) | `delete-horizontal-space` | Delete spaces around the current position |

## 4.5 Linewise movement and operation

| Key combination                          | Widget                                  | Description                                                             |
|:----------------------------------------:|:----------------------------------------|:------------------------------------------------------------------------|
| <kbd>C-a</kbd>, <kbd>home</kbd>          | `@nomarked beginning-of-line`           | Go to the beginning of line                                             |
| <kbd>C-e</kbd>, <kbd>end</kbd>           | `@nomarked end-of-line`                 | Go to the end of line                                                   |
| <kbd>S-C-a</kbd>, <kbd>S-home</kbd>      | `@marked beginning-of-line`             | Go to the beginning of line with selection                              |
| <kbd>S-C-e</kbd>, <kbd>S-end</kbd>       | `@marked end-of-line`                   | Go to the end of line with selection                                    |
| <kbd>M-m</kbd>                   (Emacs) | `@nomarked non-space-beginning-of-line` | Go to the non-space beginning of line                                   |
| <kbd>M-S-m</kbd>, <kbd>M-M</kbd> (Emacs) | `@marked non-space-beginning-of-line`   | Go to the non-space beginning of line with selection                    |
| <kbd>C-k</kbd>                           | `kill-forward-line`                     | Delete the range between the current position and the end of line       |
| <kbd>C-u</kbd>                           | `kill-backward-line`                    | Delete the range between the current position and the beginning of line |
| <kbd>S-C-p</kbd>, <kbd>S-up</kbd>        | `@marked backward-line`                 | Go to the previous line with selection                                  |
| <kbd>S-C-n</kbd>, <kbd>S-down</kbd>      | `@marked forward-line`                  | Go to the next line with selection                                      |

## 4.6 Beginning and end of command line

| Key combination     | Widget                        | Description                                 |
|:-------------------:|:------------------------------|:--------------------------------------------|
| <kbd>C-home</kbd>   | `@nomarked beginning-of-text` | Go to the beginning of text                 |
| <kbd>C-end</kbd>    | `@nomarked end-of-text`       | Go to the end of text                       |
| <kbd>S-C-home</kbd> | `@marked beginning-of-text`   | Go to the beginning of text with selection  |
| <kbd>S-C-end</kbd>  | `@marked end-of-text`         | Go to the end of text with selection        |

## 4.7 Keyboard macros

| Key combination  | Widget                 | Description                   |
|:----------------:|:-----------------------|:------------------------------|
| <kbd>C-x (</kbd> | `start-keyboard-macro` | Start recording of the macro  |
| <kbd>C-x )</kbd> | `end-keyboard-macro`   | End recording of the macro    |
| <kbd>C-x e</kbd> | `call-keyboard-macro`  | Replay the macro              |
| <kbd>C-x P</kbd> | `print-keyboard-macro` | Display the macro             |

## 4.8 History

| Key combination                                  | Widget                            | Description                                            |
|:------------------------------------------------:|:----------------------------------|:-------------------------------------------------------|
| <kbd>C-prior</kbd> <br/> <kbd>M-\<</kbd> (Emacs) | `history-beginning`               | Go to the first history entry                          |
| <kbd>C-next</kbd>  <br/> <kbd>M-\></kbd> (Emacs) | `history-end`                     | Go to the last history entry                           |
| <kbd>C-p</kbd>, <kbd>up</kbd>                    | `@nomarked backward-line history` | Go to the previous line or the previous history entry  |
| <kbd>C-n</kbd>, <kbd>down</kbd>                  | `@nomarked forward-line history`  | Go to the next line or the next history entry          |

## 4.9 Incremental search (`isearch`)

逐次検索の開始操作は以下の通りです。

| Key combination | Widget                      | Description                       |
|:---------------:|:----------------------------|:----------------------------------|
| <kbd>C-r</kbd>  | `history-isearch-backward`  | Start incremental search forward  |
| <kbd>C-s</kbd>  | `history-isearch-forward`   | Start incremental search backward |

逐次検索中の操作は以下の通りです。

| Key combination                                               | Widget                              | Description                                               |
|:-------------------------------------------------------------:|:------------------------------------|:----------------------------------------------------------|
| <kbd>\_\_defchar\_\_</kbd>                                    | `isearch/self-insert`               | Append to search target                                   |
| <kbd>C-r</kbd>                                                | `isearch/backward`                  | Search forward                                            |
| <kbd>C-s</kbd>                                                | `isearch/forward`                   | Search backward                                           |
| <kbd>C-?</kbd>, <kbd>DEL</kbd>, <kbd>C-h</kbd>, <kbd>BS</kbd> | `isearch/prev`                      | Go back to the previous search state                      |
| <kbd>\_\_default\_\_</kbd>                                    | `isearch/exit-default`              | Exit the search and do default                            |
| <kbd>C-g</kbd>                                                | `isearch/cancel`                    | Cancel the search and restore the state before the search |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                                | `isearch/exit`                      | Exit the search                                           |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                              | `isearch/accept-line`               | Exit the search and execute <kbd>RET</kbd>                |
| <kbd>C-d</kbd>                                                | `isearch/exit-delete-forward-char`  | Exit the search and delete a forward character            |

## 4.10 Non-incremental search (`nsearch`)

非逐次検索の開始操作は以下の通りです。

| Key combination                         | Widget                              | Description                                                                                                       |
|:---------------------------------------:|:------------------------------------|:------------------------------------------------------------------------------------------------------------------|
| <kbd>C-x C-p</kbd>, <kbd>C-x up</kbd>   | `history-search-backward`           | Start non-incremental prefix-search in forward direction with the string before the current position              |
| <kbd>C-x C-n</kbd>, <kbd>C-x down</kbd> | `history-search-forward`            | Start non-incremental prefix-search in backward direction backward with the string before the current position    |
| <kbd>C-x p</kbd>                        | `history-substring-search-backward` | Start non-incremental substring-search in forward direction with the string before the current position           |
| <kbd>C-x n</kbd>                        | `history-substring-search-forward`  | Start non-incremental substring-search in backward direction backward with the string before the current position |
| <kbd>C-x <</kbd>                        | `history-nsearch-backward`          | Start non-incremental prefix-search in forward direction with a user-provided string                              |
| <kbd>C-x ></kbd>                        | `history-nsearch-forward`           | Start non-incremental prefix-search in backward direction backward with a user-provided string                    |

非逐次検索中の操作は以下の通りです。

| Key combination                                 | Widget                  | Description                                         |
|:-----------------------------------------------:|:------------------------|:----------------------------------------------------|
| <kbd>C-r</kbd>, <kbd>C-p</kbd>, <kbd>up</kbd>   | `nsearch/backward`      | Search forward                                      |
| <kbd>C-s</kbd>, <kbd>C-n</kbd>, <kbd>down</kbd> | `nsearch/forward`       | Search backward                                     |
| <kbd>C-g</kbd>                                  | `nsearch/cancel`        | Cancel the current search                           |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                  | `nsearch/exit`          | Exit the current search                             |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                | `nsearch/accept-line`   | Exit the current search and execute <kbd>RET</kbd>  |
| <kbd>\_\_default\_\_</kbd>                      | `nsearch/exit-default`  | Exit the current search and do default              |

## 4.11 Insert words in history (`lastarg`)

| Key combination                        | Widget                 | Description                                           |
|:--------------------------------------:|:-----------------------|:------------------------------------------------------|
| <kbd>M-.</kbd>, <kbd>M-_</kbd> (Emacs) | `insert-last-argument` | Insert the last argument of the previous command      |
| <kbd>C-M-y</kbd> (Emacs)               | `insert-nth-argument`  | Insert the `N`[1]th argument of the previous command  |

`insert-last-argument` を実行すると単語挿入 (keymap `lastarg`) モードに入ります。単語挿入モードでは以下の操作を使用できます。

| Key combination                                                   | Widget                 | Description                                                     |
|:-----------------------------------------------------------------:|:-----------------------|:----------------------------------------------------------------|
| <kbd>\_\_default\_\_</kbd>                                        | `lastarg/exit-default` | Exit the lastarg mode and do the default                        |
| <kbd>C-g</kbd>, <kbd>C-x C-g</kbd>,<br/> <kbd>C-M-g</kbd> (Emacs) | `lastarg/cancel`       | Delete the current word and cancel the lastarg mode             |
| <kbd>M-.</kbd>, <kbd>M-_</kbd> (Emacs)                            | `lastarg/next`         | Go to the last argument of the `N`[1] entries before in history |
| <kbd>M-C-u</kbd>                                                  | `universal-arg`        | Start and end the argument input                                |
| <kbd>M--</kbd>, <kbd>M-0</kbd>, <kbd>M-1</kbd>, <kbd>M-2</kbd>, <kbd>M-3</kbd>, <kbd>M-4</kbd>, <kbd>M-5</kbd>, <kbd>M-6</kbd>, <kbd>M-7</kbd>, <kbd>M-8</kbd>, <kbd>M-9</kbd> (Emacs) | `append-arg-or lastarg/exit-default` | Set the argument |
| <kbd>C--</kbd>, <kbd>C-0</kbd>, <kbd>C-1</kbd>, <kbd>C-2</kbd>, <kbd>C-3</kbd>, <kbd>C-4</kbd>, <kbd>C-5</kbd>, <kbd>C-6</kbd>, <kbd>C-7</kbd>, <kbd>C-8</kbd>, <kbd>C-9</kbd> | `append-arg-or lastarg/exit-default` | Set the argument |
| <kbd>-</kbd>, <kbd>0</kbd>, <kbd>1</kbd>, <kbd>2</kbd>, <kbd>3</kbd>, <kbd>4</kbd>, <kbd>5</kbd>, <kbd>6</kbd>, <kbd>7</kbd>, <kbd>8</kbd>, <kbd>9</kbd> (Emacs) | `append-arg-or lastarg/exit-default` | Set the argument |

## 4.12 Settings for editing and executing commands

### 4.12.1 Bleopt `indent_offset` (Arithmetic) (v0.2)

```bash
# default
bleopt indent_offset=4
```

インデントの幅を指定します。

### 4.12.2 Bleopt `indent_tabs` (Arithmetic) (v0.2)

```bash
# default
bleopt indent_tabs=1
```

インデントにタブ文字を使用するかどうかを指定します。
0 を指定した時に空白のみでインデントします。
それ以外の時にインデントにタブ文字を使用します。

### 4.12.3 Bleopt `edit_forced_textmap` (Arithmetic) (v0.2)

```bash
# default
bleopt edit_forced_textmap=1
```

移動操作 (<kbd>up</kbd>, <kbd>down</kbd>) などにおいて、
必ず文字の配置を考慮した操作を行う事を指定します。
0 を指定した時は、文字の配置情報が最新の時にのみ配置情報を利用します。
それ以外の時、文字の配置情報が最新でなければ文字の配置情報を更新して利用します。

### 4.12.4 Bleopt `delete_selection_mode` (Empty/Non-empty) (v0.2)

```bash
# default
bleopt delete_selection_mode=1
```

非空文字列が設定されている場合、
選択範囲がある時に文字挿入で選択範囲の文字列を削除してから文字を挿入します。
空文字列が設定されている場合、選択範囲を解除してから現在位置に文字を挿入します。

### 4.12.5 Bleopt `undo_point` (v0.2)

```bash
# default
bleopt undo_point=end
```

`undo` が実行された直後のカーソル位置を指定します。
`end` を指定した場合、変更範囲の末端にカーソルを移動します。
`beg` を指定した場合、変更範囲の先頭にカーソルを移動します。
それ以外の場合、状態が記録された時のカーソル位置を復元します。

### 4.12.6 Bleopt `history_preserve_point` (Empty/Non-empty)

```bash
# default
bleopt history_preserve_point=
```

履歴移動 (既定の <kbd>up</kbd> や <kbd>down</kbd> など) を行った後のカーソル位置を指定します。
非空文字列が設定されている場合、できるだけ移動前のカーソル位置を保持します。
移動後の文字列が移動前のカーソル位置よりも短い時は、移動後の文字列の末尾に移動します。
空文字列が設定されている場合、
履歴移動でより昔の履歴に遡った時は最終行の行末に、
より最近の履歴に下った時は最初の行の行末に移動します。

### 4.12.7 Bleopt `term_cursor_external` (Arithmetic) (v0.2)

```bash
# default
bleopt term_cursor_external=0
```

外部コマンドを実行する時のカーソルの形状を `DECSCUSR` の引数として設定します。
`terminfo` に `Ss` が登録されている時に有効です。
`terminfo` に登録されていない場合でも端末が `DECSCUSR` に対応している場合には、
`blerc` に以下を記述して下さい。

```bash
_ble_term_Ss=$'\e[@1 q'
```

### 4.12.8 Bleopt `allow_exit_with_jobs` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt allow_exit_with_jobs=
```

空文字列が設定されている場合、ジョブが残っている場合には
`delete-forward-char-or-exit` (既定 <kbd>C-d</kbd>) でシェルを終了しません。
非空文字列が設定されている場合、ジョブが残っている場合でもシェルを終了します。

### 4.12.9 Bleopt `rps1` (Prompt strings) (v0.3)

```bash
# default
bleopt rps1=
```

右プロンプトを指定します。

```bash
# 時刻を表示する設定例
bleopt rps1='\t'
```

### 4.12.10 Bleopt `rps1_transient` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt rps1_transient=
```

非空文字列が設定されている場合、
新しい行に移動する時に設定変数 `rps1` によって表示されている右プロンプトを消去します。

### 4.12.11 Bleopt `prompt_eol_mark` (ANSI制御シーケンス) (v0.3)

```bash
# default
bleopt prompt_eol_mark=$'\e[94m[ble: EOF]\e[m'
```

コマンドが行頭で終了しなかった時に表示する文字列を指定します。

### 4.12.12 Bleopt `exec_errexit_mark` (ANSI制御シーケンス) (v0.4)

```bash
# default
bleopt exec_errexit_mark=$'\e[91m[ble: exit %d]\e[m'
```

コマンドの終了ステータスが非零の時に表示する文字列を指定します。
この設定が空文字列の時、終了ステータスの表示は行いません。

### 4.12.13 Bleopt `history_share` (Empty/Non-empty) (v0.4)

```bash
# default
bleopt history_share=
```

非空文字列が設定されている時、コマンドが実行される度に `$HISTFILE` と履歴の同期を行います。

### 4.12.14 Bleopt `accept_line_threshold` (Arithmetic) (v0.4)

```bash
# default
bleopt accept_line_threshold=5
```

編集関数 `accept-single-line-or-newline` の単一行モードにおける振る舞いを制御します。
負の整数に評価された時、常にコマンドを実行します。
0 に評価された時、ユーザの入力がある場合は改行を挿入して複数行モードに入ります。
正の整数 n の時、未処理のユーザ入力が n 以上の時に改行を挿入して複数行モードに入ります。

----
[ [[日本語|説明書-§4-編集]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| **§4 Edit**
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
