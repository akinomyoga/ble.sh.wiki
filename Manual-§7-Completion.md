[ [[日本語|説明書-§7-補完]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| **§7 Comp**
| [[§8 Misc|Manual-§8-Miscellaneous]]

**Under translation**

# 7. Completion

The settings for completion need to be performed through the hook `complete_load`.

```bash
# blerc (Example)

function my/complete-load-hook {
  bleopt complete_auto_delay=300
}

blehook/eval-after-load complete my/complete-load-hook
# <= ble-0.3
# ble/array#push _ble_complete_load_hook my/complete-load-hook
```


## 7.1 Starting completion (`complete`)

| Key combination                    | Widget                                 | Description                                                 |
|:----------------------------------:|:---------------------------------------|:------------------------------------------------------------|
| <kbd>C-i</kbd>, <kbd>TAB</kbd>     | `complete`                             | Start complete                                              |
| <kbd>M-?</kbd> (Emacs)             | `complete show_menu`                   | Show list of completions                                    |
| <kbd>M-*</kbd> (Emacs)             | `complete insert_all`                  | Insert all the completions                                  |
| <kbd>M-{</kbd> (Emacs)             | `complete insert_braces`               | Insert all the completions with brace expansion             |
| <kbd>C-TAB</kbd>                   | `menu-complete`                        | Start menu-complete                                         |
| <kbd>S-C-i</kbd>, <kbd>S-TAB</kbd> | `menu-complete backward`               | Start menu-complete initially selecting the last completion |
| <kbd>M-/</kbd>   (Emacs)           | `complete context=filename`            | Start completing filenames                                  |
| <kbd>M-~</kbd>   (Emacs)           | `complete context=username`            | Start completing user names                                 |
| <kbd>M-$</kbd>   (Emacs)           | `complete context=variable`            | Start completing variables                                  |
| <kbd>M-@</kbd>   (Emacs)           | `complete context=hostname`            | Start completing hostnames                                  |
| <kbd>M-!</kbd>   (Emacs)           | `complete context=command`             | Start completing commands                                   |
| <kbd>C-x /</kbd> (Emacs)           | `complete show_menu:context=filename`  | Show list of filename completions                           |
| <kbd>C-x ~</kbd> (Emacs)           | `complete show_menu:context=username`  | Show list of user name completions                          |
| <kbd>C-x $</kbd> (Emacs)           | `complete show_menu:context=variable`  | Show list of variable completions                           |
| <kbd>C-x @</kbd> (Emacs)           | `complete show_menu:context=hostname`  | Show list of hostname completions                           |
| <kbd>C-x !</kbd> (Emacs)           | `complete show_menu:context=command`   | Show list of command completions                            |
| <kbd>C-x /</kbd> (Vim)             | `menu-complete context=filename`       | Start menu-complete of filenames                            |
| <kbd>C-x ~</kbd> (Vim)             | `menu-complete context=username`       | Start menu-complete of user names                           |
| <kbd>C-x $</kbd> (Vim)             | `menu-complete context=variable`       | Start menu-complete of variables                            |
| <kbd>C-x @</kbd> (Vim)             | `menu-complete context=hostname`       | Start menu-complete of hostnames                            |
| <kbd>C-x !</kbd> (Vim)             | `menu-complete context=command`        | Start menu-complete of commands                             |
| <kbd>M-g</kbd> (Emacs)             | `complete context=glob`                | Perform pathname expansion                                  |
| <kbd>C-x *</kbd>                   | `complete context=glob:insert_all`     | Perform pathname expansion to insert all                    |
| <kbd>C-x g</kbd>                   | `complete context=glob:show_menu`      | Show list of the result of pathname expansion               |
| <kbd>C-M-i</kbd>, <kbd>M-TAB</kbd> | `complete context=dynamic-history`     | Complete by words in history                                |

### 7.1.1 Widget `complete`

```
widget: complete $opts

OPTIONS

  $opts   a colon separated list of fields

    show_menu
    enter_menu
    insert_all
    context=CONTEXT
```

既定の設定では <kbd>C-i</kbd> または <kbd>TAB</kbd> で補完を試みます。
既に候補一覧が表示されている時には後述のメニュー補完に移行します。
補完では先ず初めに補完候補の生成を実行します。
最初に Bash の組み込みコマンド `complete` によって設定したプログラム補完が試みられ、
次に `ble.sh` に組み込まれた補完候補生成器が試みられます。
補完候補が一つも生成されない場合には次に曖昧補完候補の生成が試みられます。
次に補完が実行されます。
現在入力済みの部分を接頭辞とする候補の共通一致部分が挿入されます。
補完候補が一意的な場合には、続いて候補に接尾辞や閉じ引用符が追加されます。
補完候補が2つ以上ある場合には、候補一覧を表示します。

<kbd>M-?</kbd> (Emacs 編集モード) を用いた時 (編集関数の引数 `$opts` に `show_menu` を指定した時) は、
候補を生成した後に、補完を実行せずに候補一覧を表示します。
<kbd>C-TAB</kbd> を用いた時 (編集関数の引数 `$opts` に `enter_menu` を指定した時) は、
候補を生成した後に、補完を実行せずに後述のメニュー補完に入ります。

Emacs 編集モードで <kbd>M-/</kbd>, <kbd>M-~</kbd>, <kbd>M-$</kbd>, <kbd>M-@</kbd>, <kbd>M-!</kbd> を用いた時
(編集関数の引数 `$opts` に `context=filename`, `context=username`, `context=variable`, `context=hostname`, `context=command` を指定した時)、
それぞれファイル名、ユーザ名、変数名、ホスト名、コマンド名を補完候補として生成して補完を試みます。
Emacs 編集モードで <kbd>C-x /</kbd>, <kbd>C-x ~</kbd>, <kbd>C-x $</kbd>, <kbd>C-x @</kbd>, <kbd>C-x !</kbd> を用いた時
(編集関数の引数 `$opts` に前述の `context=*` に加えて `show_menu` を指定した時),
それぞれの補完候補を生成した後、補完を実行せずに候補一覧を表示します。
Vim 編集モードで <kbd>C-x /</kbd>, <kbd>C-x ~</kbd>, <kbd>C-x $</kbd>, <kbd>C-x @</kbd>, <kbd>C-x !</kbd> を用いた時
(編集関数の引数 `$opts` に前述の `context=*` に加えて `enter_menu` を指定した時),
それぞれの補完候補を生成した後、後述のメニュー補完に入ります。

### 7.1.2 Widget `menu-complete`

```
widget: menu-complete $opts
```

`ble/widget/complete enter_menu:$opts` の別名です。
詳細は `complete` の説明を参照して下さい。

### 7.1.3 Option `complete_ambiguous` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt complete_ambiguous=1
```

非空文字列の時、曖昧一致する補完候補を生成します。
空文字列を設定した時、曖昧一致する補完候補の生成を無効化します。

### 7.1.4 Option `complete_contract_function_names` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt complete_contract_function_names=1
```

非空文字列の時、関数名を他のファイル名と同様に `/` 区切りで補完候補の生成を行います。
空文字列の時、`/` を含む全ての関数名を一度に候補として生成します。

### 7.1.5 Option `complete_polling_cycle` (Arithmetic) (v0.2)

```bash
# default
bleopt complete_polling_cycle=50     # ble-0.3
bleopt complete_stdin_frequency=50   # ble-0.2 (互換性 obsoleted)
```

補完候補の生成中にユーザの入力があると補完がキャンセルされ、
その場でユーザの入力に応答します。
この設定変数でユーザの入力をチェックする間隔 (単位は候補の生成数) を指定します。

### 7.1.6 Option `complete_allow_reduction` (Empty/Non-empty) (v0.4)

```bash
# default
bleopt complete_allow_reduction=     # ble-0.4
```

外部の枠組みで生成された補完候補が既に入力済みの文字列を含まない時、
この設定が空文字列ならば一意確定の時にのみ遡って書き換える事を許します。
非空文字列ならば常に遡って書き換える事を許します。

### 7.1.7 Bash 設定 `no_empty_cmd_completion`

```bash
# bashrc

# default
shopt -u no_empty_cmd_completion
```

Bash の設定 `no_empty_cmd_completion` で振る舞いが変わります。
設定されている場合は、空文字列によるコマンド名候補生成を実行しません。

### 7.1.8 Bash 設定 `no_empty_cmd_completion`

```bash
# bashrc

# default
shopt -s force_fignore
```

Bash の設定 `force_fignore` で振る舞いが変わります。
設定されている場合は、ファイル名以外の候補生成についてもシェル変数 `FIGNORE` によるフィルタを実施します。
シェル変数 `FIGNORE` にコロン区切りで指定された接尾辞を持つ候補は削除されます。

### 7.1.9 Readline variable `completion-ignore-case`

```bash
# bashrc

# default
bind 'set completion-ignore-case off'
```

Readline の設定 `completion-ignore-case` で振る舞いが変わります。
候補生成時に大文字・小文字を区別しません。

### 7.1.10 Readline variable `skip-completed-text`

```bash
# bashrc

# default
bind 'set skip-completed-text off'
```

Readline の設定 `skip-completed-text` で振る舞いが変わります。
補完確定時にカーソルの右側にある補完内容に一致する文字列を削除します。

### 7.1.11 Readline variable `visible-stats`

```bash
# bashrc

# default
bind 'set visible-stats off'
```

メニュー補完のファイル名候補を表示する時にファイルの種類を示す接尾辞を表示します。
シンボリックリンクの場合は `@` を、ディレクトリの場合は `/` を、実行可能なファイルの場合には `*` を付加します。

### 7.1.12 Readline variable `mark-directories`

```bash
# bashrc

# default
bind 'set mark-directories on'
```

ディレクトリ名の補完直後に `/` を挿入します。

### 7.1.13 Readline variable `mark-symlinked-directories`

```bash
# bashrc

# default
bind 'set mark-symlinked-directories on'
```

ディレクトリを指しているシンボリックリンクの補完直後に `/` を挿入します。

### 7.1.14 Readline variable `match-hidden-files`

```bash
# bashrc

# default
bind 'set match-hidden-files on'
```

ファイル名候補の生成時に `.` で始まるファイル名に一致します。

### 7.1.15 Readline variable `menu-complete-display-prefix`

```bash
# bashrc

# default
bind 'set menu-complete-display-prefix off'
```

メニュー補完において接頭辞部分を表示します。
例えば、通常は `dir/file*` の形の補完候補を表示する時、ディレクトリ名 `dir/` は省略されますが、
このオプションを有効にすると省略をせずに全て表示します。

## 7.2 Menu completion (`menu-complete`)

候補一覧が表示されている状態で <kbc>C-i</kbd> または <kbd>TAB</kbd> を入力するとメニュー補完に入ります。
メニュー補完に入る操作 (<kbd>C-TAB</kbd> または Vim 編集モードの
<kbd>C-x /</kbd>, <kbd>C-x ~</kbd>, <kbd>C-x $</kbd>, <kbd>C-x @</kbd>, <kbd>C-x !</kbd>) を用いてメニュー補完に入ることもできます。
メニュー補完の中にいる時、以下の操作が有効です。

| Key combination                    | Widget                       | Description                                 |
|:----------------------------------:|:-----------------------------|:--------------------------------------------|
| <kbd>C-m</kbd>, <kbd>RET</kbd>     | `menu_complete/accept`       | Accept                                      |
| <kbd>C-g</kbd>                     | `menu_complete/cancel`       | Cancel                                      |
| <kbd>\_\_default\_\_</kbd>         | `menu_complete/exit-default` | Exit menu-complete and do default operation |
| <kbd>C-f</kbd>, <kbd>right</kbd>   | `menu/forward`               | Next completion                             |
| <kbd>C-i</kbd>, <kbd>TAB</kbd>     | `menu/forward cyclic`        | Next completion (cyclic)                    |
| <kbd>C-b</kbd>, <kbd>left</kbd>    | `menu/backward`              | Previous completion                         |
| <kbd>C-S-i</kbd>, <kbd>S-TAB</kbd> | `menu/backward cyclic`       | Previous completion (cyclic)                |
| <kbd>C-n</kbd>, <kbd>down</kbd>    | `menu/forward-line`          | Go to completion at next line               |
| <kbd>C-p</kbd>, <kbd>up</kbd>      | `menu/backward-line`         | Go to completion at previous line           |
| <kbd>prior</kbd>                   | `menu/backward-page`         | Go to the previous page                     |
| <kbd>next</kbd>                    | `menu/forward-page`          | Go to the next page                         |
| <kbd>home</kbd>                    | `menu/beginning-of-page`     | Go to the beginning of the page             |
| <kbd>end</kbd>                     | `menu/end-of-page-page`      | Go to the end of the page                   |


### 7.2.1 Option `complete_menu_complete` (Empty/Non-empty)

```bash
# default
bleopt complete_menu_complete=1
```

非空文字列が設定されている場合、
候補一覧が表示されている時に <kbd>C-i</kbd> または <kbd>TAB</kbd> を入力した時
(Widget `complete` を呼び出した時)、メニュー補完に入ります。
空文字列が設定されている場合、メニュー補完に入らずに通常の補完を再度試みます。

### 7.2.2 Option `complete_menu_style` (v0.3)

```bash
# default
bleopt complete_menu_style=align-nowrap
```

候補一覧の見た目を制御します。
値 `dense` が指定されている場合、全候補を空白区切りで並べます。
候補が行を跨ることもあります。
値 `dense-nowrap` が指定されている場合、
候補が行を跨がらないように適宜改行を挿入して全候補を空白区切りで並べます。
値 `align` が指定されている場合、候補が縦に並ぶ様に間隔を調整して並べます。
値 `align-nowrap` が指定されている場合、
候補が行内に収まらない時に適宜改行を挿入して、間隔を調整して候補を並べます。
値 `linewise` が指定されている場合、一行に一候補ずつ表示します。
値 `desc` が指定されている場合、一行に一候補ずつ説明付きで表示します。
値 `desc-raw` が指定されている場合は、更に説明に含まれる制御シーケンスが処理されます。

### 7.2.3 Option `complete_menu_align` (Arithmetic) (v0.3)

```bash
# default
bleopt complete_menu_align=20
```

設定変数 `complete_menu_style` に `align` または `align-wrap` が設定されている時に使われます。
候補を並べる間隔の単位の最大幅を指定します。

### 7.2.4 Option `menu_linewise_prefix` (printf format/ANSI) (v0.4)

```bash
# default
bleopt menu_linewise_prefix=

# 設定例
bleopt menu_linewise_prefix=' \e[1;32m%d:\e[m '
```

設定変数 `complete_menu_style` に `linewise` を指定している時、
各項目の先頭に表示する項目番号の printf 書式を指定します。ANSI制御機能が有効です。

## 7.3 Auto suggestions (auto-complete) (Bash 4.0+) (v0.3)

Bash 4.0 以降で自動補完 (推測候補) が有効になります。

| Key combination                                  | Widget                         | Description                                                       |
|:------------------------------------------------:|:-------------------------------|:------------------------------------------------------------------|
| <kbd>C-g</kbd>                                   | `auto_complete/cancel`         | Cancel the auto-complete                                          |
| <kbd>S-RET</kbd>, <kbd>S-C-m</kbd>               | `auto_complete/insert`         | Insert the current completion                                     |
| <kbd>C-f</kbd>, <kbd>right</kbd>, <kbd>end</kbd> | `auto_complete/insert-on-end`  | Insert on the end of line or otherwise cancel and do the default  |
| <kbd>M-f</kbd>, <kbd>M-right</kbd> (Emacs)       | `auto_complete/insert-word`    | Insert the first word in completion                               |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                 | `auto_complete/accept-line`    | Insert the current completion and execute the command line        |
| <kbd>\_\_defchar\_\_</kbd>                       | `auto_complete/self-insert`    | Insert a character                                                |
| <kbd>\_\_default\_\_</kbd>                       | `auto_complete/cancel-default` | Cancel the auto-complete and do the default                       |

### 7.3.1 Option `complete_auto_complete` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt complete_auto_complete=1
```

非空文字列が設定されている時、自動補完が有効です。
空文字列が設定されている時、自動補完は無効化されます。

### 7.3.2 Option `complete_auto_delay` (Arithmetic) (v0.3)

```bash
# default
bleopt complete_auto_delay=1
```

ユーザが最後に入旅行を行ってから自動補完を開始するまでの待ち時間を設定します。単位はミリ秒です。

### 7.3.3 Option `complete_auto_history` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt complete_auto_history=1
```

非空文字列が設定されている時、
履歴から現在のコマンドラインに前方一致する履歴行を検索し自動補完します。

### 7.3.4 Option `complete_auto_wordbreaks` (Empty/Non-empty) (v0.4)

```bash
# default
bleopt complete_auto_wordbreaks=$' \t\n'
```

自動補完の単語挿入 (<kbd>M-right</kbd>) で用いる単語の区切り文字を設定します。

### 7.3.5 Face `auto_complete` (v0.3)

```bash
# default
ble-color-setface auto_complete bg=254,fg=238
```

自動補完に依って呈示されている文字列を表示するのに使われる描画設定です。

## 7.4 Filtering menu (`menu-filter`) (Bash 4.0+) (v0.3)

Bash 4.0 以降で候補絞り込みが有効になります。
候補一覧を表示した状態で入力を続けると、
入力した内容に応じて候補が絞り込まれます。

### 7.4.1 Option `complete_menu_filter` (Empty/Non-empty) (v0.3)

```bash
# default
bleopt complete_menu_filter=1
```

非空文字列が設定されている時、候補絞り込みが有効になります。
空文字列が設定されている時、候補絞り込みは無効化されます。

### 7.4.2 Face `menu_filter_fixed` (v0.3)

```bash
# default
ble-color-setface menu_filter_fixed bold
```

候補絞り込みの固定部分を表示するのに使う描画設定です。

### 7.4.3 Face `menu_filter_input` (v0.3)

```bash
# default
ble-color-setface menu_filter_input fg=16,bg=229
```

候補絞り込みの編集範囲を表示するのに使う描画設定です。


## 7.5 Static abbreviation expansion (`sabbrev`)

| Key combination                                                     | Widget           | Description                |
|:-------------------------------------------------------------------:|:-----------------|:---------------------------|
| <kbd>M-'</kbd>, <kbd>C-x '</kbd> (Emacs) <br/> <kbd>C-]</kbd> (Vim) | `sabbrev-expand` | Perform sabbrev expansion  |

静的略語展開は `zsh-abbreviations` のような機能を提供します。
静的略語展開は <kbd>SP</kbd> (widget `magic-space`)、
または <kbd>M-'</kbd>, <kbd>C-x '</kbd> (Emacs), <kbd>C-]</kbd> (Vim) (widget `sabbrev-expand`)
によって実行されます。

### 7.5.1 Function `ble-sabbrev`

```bash
# hook:complete_load

ble-sabbrev [WORD=VALUE|WORD=]...
ble-sabbrev -m [WORD=COMMAND|WORD=]...
```

`ble-sabbrev` は略語展開を登録する関数です。
各引数の一番左の `=` の左辺を `WORD` と解釈し、右辺を `VALUE` と解釈します。
`WORD` を `VALUE` に展開する略語展開を追加します。
`VALUE` を省略した場合、その `WORD` に設定された略語展開を削除します。

`-m` オプションに続いて指定を行った場合は、最初の `=` の右辺を `COMMAND` と解釈します。
展開時に `COMMAND` をシェルコマンドとして実行して生成された候補による補完を開始します。
`COMMAND` は 配列 `COMPREPLY` に単語候補を格納するか、
`ble/complete/cand/yield` 関数を用いて詳細を指定して候補を生成します。

```bash
# hook:complete_load

# 設定例
ble-sabbrev L='| less'
ble-sabbrev '\date'='date +%F'
```

## 7.6 Dynamic abbreviation expansion (`dabbrev`)

動的略語展開は、
現在の単語に前方一致する単語 (空白またはシェル変数 `COMP_WORDBREAKS` に含まれる文字で区切られた文字列)
を履歴から検索して補完する機能です。
<kbd>C-x C-r</kbd> で動的略語展開を開始します。

| Key combination    | Widget           | Description             |
|:------------------:|:-----------------|:------------------------|
| <kbd>C-x C-r</kbd> | `dabbrev-expand` | Start dabbrev expansion |

動的略語展開を実行している時の操作は以下のようにします。

| Key combinations                 | Widget                 | Description                                                 |
|:--------------------------------:|:-----------------------|:------------------------------------------------------------|
| <kbd>C-r</kbd>                   | `dabbrev/next`         | Go to next expansion                                        |
| <kbd>C-s</kbd>                   | `dabbrev/prev`         | Go to previous expansion                                    |
| <kbd>C-g</kbd>                   | `dabbrev/cancel`       | Cancel                                                      |
| <kbd>C-m</kbd>, <kbd>RET</kbd>   | `dabbrev/exit`         | Exit with the current expansion                             |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd> | `dabbrev/exit`         | Exit with the current expansion and perform <kbd>RET</kbd>  |
| <kbd>\_\_default\_\_</kbd>       | `dabbrev/exit-default` | Exit with the current expansion and do the default          |

----
[ [[日本語|説明書-§7-補完]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| **§7 Comp**
| [[§8 Misc|Manual-§8-Miscellaneous]]
