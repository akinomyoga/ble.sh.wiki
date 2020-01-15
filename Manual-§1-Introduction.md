[ [[日本語|説明書-§1-基本]] | **English** ] ≫
Manual [<span></span>**§1 Intro**
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]

# 1. Introduction to `ble.sh`

ble.sh - Bash Line Editor (version 0.4)

`ble.sh` is a line editor written in pure Bash scripts as a Bash configuration which can be sourced from `.bashrc`.
This replaces the default line editor of Bash, GNU Readline, to provide various features.

- **Syntax highlighting**: Highlight command lines input by users as in `fish` and `zsh-syntax-highlighting`.
  Unlike the simple highlighting in `zsh-syntax-highlighting`, `ble.sh` performs syntactic analysis to enable the correct highlighting of complex structures such as nested command substitutions, multiple here documents, etc.
- **Enhanced completion**:
  Support syntax-aware completion, completion with quotes and parameter expansions in prefix texts, ambiguous candidate generation, etc.
  Also **menu-complete** supports selection of candidates in menu (candidate list) by cursor keys, <kbd>TAB</kbd> and <kbd>S-TAB</kbd>.
  The feature **auto-complete** supports the automatic suggestion of completed texts as in `fish` and `zsh-autosuggestions` (with Bash 4.0+).
  The feature **menu-filter** integrates automatic filtering of candidates into menu completion (with Bash 4.0+).
  There are other functionalities such as **dabbrev** and **sabbrev** like `zsh-abbreviations`.
- **Vim editing mode**: Enhance `readline`'s vi editing mode available with `set -o vi`.
  Vim editing mode supports various vim modes such as char/line/block visual/select mode, replace mode, command mode, operator pending mode as well as insert mode and normal mode.
  Vim editing mode supports various operators, text objects, registers, keyboard macros, marks, etc.
  It also provides `vim-surround` as an option.

## 1.1 Install & Update

The `ble.sh` is available from [the repository on GitHub](https://github.com/akinomyoga/ble.sh)
under [3-Clause BSD License](https://github.com/akinomyoga/ble.sh/blob/master/LICENSE.md).
In the following description, please replace `$HOME/.local/share/blesh` with the place you like to install the blesh.

**Option 1: When you do not have GitHub account, or have not registered SSH public keys**

Requirements: git, GNU make and GNU awk

```bash
git clone https://github.com/akinomyoga/ble.sh.git
cd ble.sh
make
make INSDIR="$HOME/.local/share/blesh" install
```

**Option 2: When you have registered SSH public keys to your GitHub account**

Requirements: git, GNU make and GNU awk

```bash
git clone git@github.com:akinomyoga/ble.sh.git
cd ble.sh
make
make INSDIR="$HOME/.local/share/blesh" install
```

**Option 3: Use curl to get generated ble.sh v0.3 (the release version)**

Requirements: curl, xz and GNU tar

```bash
curl -LO https://github.com/akinomyoga/ble.sh/releases/download/v0.3.1/ble-0.3.1.tar.xz
tar xJf ble-0.3.1.tar.xz
cp -r ble-0.3.1 "$HOME/.local/share/blesh"
```

**Option 4: Use wget to get generate ble.sh v0.3 (the latest release)**

Requirements: wget, xz and GNU tar

```bash
wget https://github.com/akinomyoga/ble.sh/releases/download/v0.3.1/ble-0.3.1.tar.xz
tar xJf ble-0.3.1.tar.xz
cp -r ble-0.3.1 "$HOME/.local/share/blesh"
```

**Update**

Requirements: git, GNU make and GNU awk

In the session with `ble.sh` loaded, please run the command `ble-update` (for ble-0.3 and later).

```bash
ble-update   # ble-0.3+
```

Or, if you have already the clone of the git repository, you can update ble.sh by the following commands.

```bash
cd ble.sh   # Enter the directory of the repository of ble.sh
git pull
make
make INSDIR="$HOME/.local/share/blesh" install
```

## 1.2 Settings

設定の一例です。`~/.bashrc` に以下のように記述します。

```bash
# bashrc

# .bashrc の先頭近くに以下を記述します
[[ $- == *i* ]] &&
  source "$HOME/.local/share/blesh/ble.sh" --noattach --rcfile "$HOME/.blerc"

# 通常の設定は間に書きます。

# .bashrc の末端近くに以下を記述します。
((_ble_bash)) && ble-attach
```

`~/.blerc` に `ble.sh` 専用の設定を記述します。
例えば以下のようにして設定コマンドを並べます。
`~/.blerc` は Bash スクリプトとして `source` されるので、
通常のコマンドや `if`, `while` などの制御構文を使うことができます。

```bash
# blerc (例)

bleopt char_width_mode=east
bleopt input_encoding=UTF-8
bleopt edit_abell=1
bleopt edit_vbell= vbell_default_message=' Wuff, -- Wuff!! ' vbell_duration=2000
```

### 1.2.1 Function `bleopt [name[=value|:=value]...]` (設定変数の設定)

現在の設定を表示、または設定を変更するのに使う関数です。
引数無しで呼び出すと、全ての設定変数について現在の設定を出力します。
`name=value` の形式の引数を指定すると、既存の設定変数 `name` に値 `value` を設定します。
設定変数 `name` が存在しない場合はエラーとなります。
`value` に無効な値を指定した場合はエラーとなります。
`name:=value` の形式の引数を指定すると、設定変数 `name` がなければ新しく作成し、値 `value` を設定します。
`name` の形式の引数を指定すると、その設定変数の現在の値を出力します。
設定変数 `name` が存在しない場合はエラーとなります。

以下に中でも基本的な設定変数について説明します。
それ以外の設定変数は関連する各記述の場所において説明します。

### 1.2.2 Function `blehook [hook_name+=shell-command]` (フックの設定)

(ble-0.4以降) 指定した名前のフックに対してハンドラを追加します。
引数を何も指定しなかった場合は現在登録されているフックとハンドラの一覧を出力します。

```bash
# ハンドラの登録
blehook hook_name+=shell-command

# ハンドラの削除
blehook hook_name-=shell-command

# ハンドラの設定 (既存のハンドラは破棄)
blehook hook_name=shell-command

# フックとハンドラの一覧
blehook
```

基本的なフック名として以下のものが用意されています。

| フック名     | 引数     | Description                                                                           |
|:------------:|:---------|:--------------------------------------------------------------------------------------|
| `PRECMD`     | なし     | プロンプト更新時 (`PROMPT_COMMAND` の直後)                                            |
| `ADDHISTORY` | コマンド | コマンド履歴に行を追加する時 (終了ステータスが失敗の時、履歴追加がキャンセルされます) |
| `PREEXEC`    | コマンド | コマンド実行直前                                                                      |
| `POSTEXEC`   | なし     | コマンド実行直後                                                                      |
| `ERR`        | なし     | コマンド実行直後、終了ステータスが非零の時                                            |
| `CHPWD`      | なし     | コマンド実行終了後にカレントディレクトリ `$PWD` が変化していた時                      |
| `EXIT`       | なし     | Bash が終了する時                                                                     |

## 1.3 Basic settings

### 1.3.1 Bleopt `char_width_mode` (East_Asian_Width)

```bash
# default

bleopt char_width_mode=auto # ble-0.3以降
bleopt char_width_mode=east # ble-0.2以前
```

設定 `char_width_mode` を用いて、曖昧文字幅を持つ文字 (Unicode 参考特性 `East_Asian_Width` が `A` (Ambiguous) の文字) の幅を制御できます。
現在は 4 つの選択肢 `emacs`, `west`, `east`, 'auto' が用意されています。
設定値 `emacs` を指定した場合、GNU Emacs における既定の文字幅と同じ物を使います。
設定値 `west` を指定した場合、全ての曖昧文字幅を 1 (半角) と解釈します。
設定値 `east` を指定した場合、全ての曖昧文字幅を 2 (全角) と解釈します。
設定値 `auto` を指定した場合、`west` か `east` かを端末とのやり取りに基づいて自動判定します。
既定値は `auto` です。この設定変数は、利用している端末の振る舞いに応じて適切に設定する必要があります。
例えば `west` に設定する場合は以下の様にします:

```bash
bleopt char_width_mode='west'
```

### 1.3.2 Bleopt `input_encoding` (Character encoding)

設定 `input_encoding` は入力の文字コードを制御するのに使います。現在 `UTF-8` と `C` のみに対応しています。
設定値 `C` を指定した場合は、受信したバイト値が直接文字コードであると解釈されます。
既定値は `UTF-8` です。`C` に設定を変更する場合には以下の様にします:

```bash
bleopt input_encoding='C'
```

### 1.3.3 Bleopt `pager` (v0.2)

```bash
# default
bleopt pager=
```

`ble.sh` が情報を表示するに使用するページャを指定します。
この値が空文字列の時、シェル変数 `$PAGER` の値が使用されます。
シェル変数 `$PAGER` も空文字列の時、
`less`, `pager`, `more`, `cat` の順にコマンドが試されます。


## 1.4 Tips

### 1.4.1 Multi-line mode

コマンドラインに改行が含まれている場合、複数行モード (`MULTILINE` モード) になります。

<kbd>C-v RET</kbd> または <kbd>C-q RET</kbd> または (Emacs 編集モードで) <kbd>M-RET</kbd> とすると改行をコマンドラインの一部として入力できます。
複数行モードでは、<kbd>RET</kbd> (<kbd>C-m</kbd>) はコマンドの実行ではなく新しい改行の挿入になります。
複数行モードでは、<kbd>C-j</kbd> を用いてコマンドを実行して下さい。

`shopt -s cmdhist` が設定されているとき (既定)、もし <kbd>RET</kbd> (<kbd>C-m</kbd>) を押した時にコマンドラインが構文的に閉じていなければ、コマンドの実行ではなく改行の挿入を行います。

### 1.4.2 Vim editing mode

`ble.sh` には Bash 既定の Readline と同様に Emacs 編集モード (既定) と Vim 編集モードがあります。
`.bashrc` (もしくは `.blerc`) に `set -o vi` が設定されているとき、または `.inputrc` に `set editing-mode vi` が設定されているとき、Vim 編集モードが有効になります。
Vim モードの簡単な設定については [[Vimモードの導入|Vi-(Vim)-編集モード]] を御覧ください。

----
[ [[日本語|説明書-§1-基本]] | **English** ] ≫
Manual [<span></span>**§1 Intro**
| [[§2 Color|Manual-§2-Graphics]]
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
