[ **日本語** | [[English|Manual-§5-Emacs-Mode]] ] ≫
説明書 [<span></span>[[§1 基本|説明書-§1-基本]]
| [[§2 描画|説明書-§2-描画]]
| [[§3 束縛|説明書-§3-キーバインディング]]
| [[§4 編集|説明書-§4-編集]]
| **§5 Emacs**
| [[§6 Vim|説明書-§6-Vim]]
| [[§7 補完|説明書-§7-補完]]
| [[§8 他|説明書-§8-その他]]
| [[索引|説明書-索引]]]

# 5. Emacs 編集モード

Emacs 編集モードは基本的に「4. コマンドライン編集」で説明したものと同じです。
以下に Emacs 編集モード特有の操作について説明します。

## 5.1 編集操作

**文字挿入・削除**

| 操作                           | *widget*                                       | 説明                                     |
|:------------------------------:|:-----------------------------------------------|:-----------------------------------------|
| <kbd>C-q</kbd>, <kbd>C-v</kbd> | `emacs/quoted-insert`                          | 次のキー入力の文字をそのまま挿入         |
| <kbd>paste_begin</kbd>         | `emacs/bracketed-paste`                        | 貼り付け開始                             |
| <kbd>C-d</kbd>                 | `delete-region-or delete-forward-char-or-exit` | 範囲削除または一文字削除またはログアウト |

**元に戻す・やり直す**

| 操作                                                                                                    | *widget*       | 説明                   |
|:-------------------------------------------------------------------------------------------------------:|:---------------|:-----------------------|
| <kbd>C-_</kbd>, <kbd>C-DEL</kbd>, <kbd>C-BS</kbd>, <kbd>C-/</kbd>, <kbd>C-x u</kbd>, <kbd>C-x C-u</kbd> | `emacs/undo`   | 元に戻す               |
| <kbd>C-x U</kbd>, <kbd>C-x C-S-u</kbd>                                                                  | `emacs/redo`   | やり直す               |
| <kbd>M-r</kbd>                                                                                          | `emacs/revert` | 編集開始前の状態に戻す |

**内部用途**

| 操作                              | *widget*                  |
|:---------------------------------:|:--------------------------|
| <kbd>\_\_attach\_\_</kbd>         | `safe/__attach__`         |
| <kbd>\_\_before\_widget\_\_</kbd> | `emacs/__before_widget__` |
| <kbd>\_\_after\_widget\_\_</kbd>  | `emacs/__after_widget__`  |
| <kbd>C-\</kbd>, <kbd>C-^</kbd>    | `bell`                    |

## 5.2 シェルとしての機能

**展開**

| 操作             | *widget*              | 説明                                                                           |
|:----------------:|:----------------------|:-------------------------------------------------------------------------------|
| <kbd>M-^</kbd>   | `history-expand-line` | 履歴展開を実行                                                                 |
| <kbd>SP</kbd>    | `magic-space`         | 各種展開を実行の後に空白挿入                                                   |
| <kbd>/</kbd>     | `magic-slash`         | 名前付きディレクトリ展開 (`~` で始まる静的略語展開) を実行の後にスラッシュ挿入 |
| <kbd>M-C-e</kbd> | `shell-expand-line`   | シェル展開を実行                                                               |
| <kbd>M-&</kbd>   | `tilde-expand`        | チルダ展開を実行                                                               |

**コマンド実行・キャンセル**

| 操作                                                 | *widget*                        | 説明                                                             |
|:----------------------------------------------------:|:--------------------------------|:-----------------------------------------------------------------|
| <kbd>C-c</kbd>                                       | `discard-line`                  | 現在行を破棄                                                     |
| <kbd>C-j</kbd>, <kbd>C-RET</kbd>                     | `accept-line`                   | 現在の行を実行                                                   |
| <kbd>C-m</kbd>, <kbd>RET</kbd>                       | `accept-single-line-or-newline` | 改行挿入 (複数行モード・コマンドが不完全の時) または現在行を実行 |
| <kbd>C-o</kbd>                                       | `accept-and-next`               | 現在行を実行し次の履歴項目に移動                                 |
| <kbd>C-x C-e</kbd>                                   | `edit-and-execute-command`      | 現在行をエディタで編集し実行                                     |
| <kbd>M-#</kbd>                                       | `insert-comment`                | コメント挿入                                                     |
| <kbd>C-g</kbd>, <kbd>C-x C-g</kbd>, <kbd>C-M-g</kbd> | `bell`                          | キャンセル                                                       |

**その他**

| 操作                           | *widget*                | 説明                         |
|:------------------------------:|:------------------------|:-----------------------------|
| <kbd>C-l</kbd>                 | `clear-screen`          | 画面をクリア                 |
| <kbd>C-M-l</kbd>               | `redraw-line`           | 現在編集行を再描画           |
| <kbd>f1</kbd>                  | `command-help`          | 現在のコマンドのヘルプを表示 |
| <kbd>C-x C-v</kbd>             | `display-shell-version` | 現在のシェルバージョンを表示 |
| <kbd>C-z</kbd>, <kbd>M-z</kbd> | (command) `fg`          | 一時停止中のジョブを再開     |

## 5.3 Emacs 編集モード特有の設定<a id="sec-emacs-mode-settings" href="#user-content-sec-emacs-mode-settings">†</a>

Emacs 編集モード特有の設定は hook `keymap_emacs_load` 経由で実行することができます。

```bash
# blerc (例)

function my/emacs-load-hook {
  # Emacs 編集モード特有の設定
  ...
}

blehook/eval-after-load keymap_emacs my/emacs-load-hook
# ble-0.3以前
# ble/array#push _ble_keymap_emacs_load_hook my/emacs-load-hook
```

### 5.3.1 設定変数 `prompt_emacs_mode_indicator` (プロンプト文字列) (v0.4)<sup><a id="bleopt-prompt_emacs_mode_indicator" href="#user-content-bleopt-prompt_emacs_mode_indicator">†</a></sup>

Info行に配置されるモード表示の内容をプロンプト文字列で指定します。

[ 注意: 以下の設定は `keymap_emacs_load` フックを通して設定する必要があります。
[この節の初めのコード例](#user-content-sec-emacs-mode-settings) を御覧ください。 ]

```bash
# hook:keymap_emacs_load

# 既定値
bleopt prompt_emacs_mode_indicator='\q{keymap:emacs/mode-indicator}'
```

### 5.3.2 プロンプトシーケンス `\q{keymap:emacs/mode-indicator}` (v0.4)<sup><a id="backslash-keymap-emacs-mode-indicator" href="#user-content-backslash-keymap-emacs-mode-indicator">†</a></sup>

複数行モードにおいてモード名およびヒントに展開されます。
複数行モードの外では空文字列に展開されます。

```
\q{keymap:emacs/mode-indicator}  # 展開例: -- MULTILINE -- (RET or C-m: insert a newline, C-j: run)
```

### 5.3.3 設定変数 `keymap_emacs_mode_string_multiline` (ANSI制御シーケンス) (v0.4)<sup><a id="bleopt-keymap_emacs_mode_string_multiline" href="#user-content-bleopt-keymap_emacs_mode_string_multiline">†</a></sup>

複数行編集モードにおいて `\q{keymap:emacs/mode-indicator}` で使用するモード名を指定します。

[ 注意: 以下の設定は `keymap_emacs_load` フックを通して設定する必要があります。
[この節の初めのコード例](#user-content-sec-emacs-mode-settings) を御覧ください。 ]

```bash
# hook:keymap_emacs_load

# 既定値
bleopt keymap_emacs_mode_string_multiline=$'\e[1m-- MULTILINE --\e[m'

# 複数行編集モードでも モード名を表示しない
bleopt keymap_emacs_mode_string_multiline=
```

----
[ **日本語** | [[English|Manual-§5-Emacs-Mode]] ] ≫
説明書 [<span></span>[[§1 基本|説明書-§1-基本]]
| [[§2 描画|説明書-§2-描画]]
| [[§3 束縛|説明書-§3-キーバインディング]]
| [[§4 編集|説明書-§4-編集]]
| **§5 Emacs**
| [[§6 Vim|説明書-§6-Vim]]
| [[§7 補完|説明書-§7-補完]]
| [[§8 他|説明書-§8-その他]]
| [[索引|説明書-索引]]]
