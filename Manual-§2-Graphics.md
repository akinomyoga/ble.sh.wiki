[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| **§2 Color**
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]

# 2. Graphics settings

## 2.1 Graphics specifier (<i>gspec</i>)

Graphics specifier (<i>gspec</i>) is a string which describes the style of graphics rendition such as highlighting, underline and other text decorations.
<i>gspec</i> is a list of single specifiers sperated by commas.
Single specifiers have one of the following forms.

| Specifier   | Attribute                                                                       |
|:-----------:|:--------------------------------------------------------------------------------|
| `bold`      | Bold (high intensity in some terminals)                                         |
| `underline` | Underline                                                                       |
| `blink`     | Blink (low intensity foreground or high intensity background in some terminals) |
| `invis`     | Invisible characters                                                            |
| `reverse`   | Reversed video (exchange foreground and background in some terminals)           |
| `strike`    | Strike line                                                                     |
| `italic`    | Italic shape                                                                    |
| `standout`  | Emphasize. This is synonym for `bold,reverse`                                   |
| `fg=name`   | Set foreground color, where `name` specifies the color as described next        |
| `bg=name`   | Set background color, where `name` specifies the color as described next        |
| `none`      | No attribute (preceeding attributes are ignored)                                |

The following color names can be specified for <i>name</i> in the above table.

| Color name      | Color                   | Color name      | Color                    |
|:---------------:|:-----------------------:|:---------------:|:------------------------:|
| `default`       | Default                 | `transparent`   | Default                  |
| `black`         | Black   (low intensity) | `gray`          | Black   (high intensity) |
| `brown`         | Red     (low intensity) | `red`           | Red     (high intensity) |
| `green`         | Green   (low intensity) | `lime`          | Green   (high intensity) |
| `olive`         | Yellow  (low intensity) | `yellow`        | Yellow  (high intensity) |
| `navy`          | Blue    (low intensity) | `blue`          | Blue    (high intensity) |
| `purple`        | Magenta (low intensity) | `magenta`       | Magenta (high intensity) |
| `teal`          | Cyan    (low intensity) | `cyan`          | Cyan    (high intensity) |
| `silver`        | White   (low intensity) | `white`         | White   (high intensity) |
| `orange`        | Orange                  |                 |                          |

The color <i>name</i> can also be specified by the following form based on color spaces.

| Color name      | Color space     | Arguments                                                                                           |
|:---------------:|:---------------:|:----------------------------------------------------------------------------------------------------|
| `I`             | 256 index color | I is an integer in the range 0-255 (16 basic colors + 6x6x6 RGB cube + 24 grayscale)                |
| `#RGB`          | RGB             | R, G and B are 1 digit hexadecimal numbers                                                          |
| `#RRGGBB`       | RGB             | RR, GG and BB are 2 digit hexadecimal numbers                                                       |
| `rgb:R/G/B`     | RGB             | each of R, G and B are an integer in the range 0-255 or a percentile in the range 0%-100%           |
| `cmy:C/M/Y`     | CMY             | each of C, M and Y are an integer in the range 0-255 or a percentile in the range 0%-100%           |
| `cmyk:C/M/Y/K`  | CMYK            | each of C, M, Y and K are a decimal number in the range 0-255 or a percentile in the range 0%-100%  |
| `hsl:H/S%/L%`   | HSL             | H is an integer (with modulo 360), and S and L are integers in the range 0-100                      |
| `hsb:H/S%/B%`   | HSB, HSV        | H is an integer (with modulo 360), and S and B are integers in the range 0-100                      |

For example, <i>gspec</i> `bg=black,fg=white,bold,underline` reprensents a graphic rendition of "underlined white bold characters on the black background".

## 2.2 Face (<i>face</i>)

A face (<i>face</i>) is a named graphic setting for which a <i>gspec</i> can be assigned.
Various faces are used in ble.sh to draw various texts with syntax highlighting, etc.

### 2.2.1 Function `ble-color-setface`

#### 2.2.1.1 Set face

```bash
ble-color-setface face_name [type:]spec
```

This command can be used to specify a graphics setting for `face_name`.
The prefix `type`, which is available in ble-0.4 or later, can be used to select the type of the graphics specification.

| `type`            | `spec`                                                              |
|:-----------------:|:-------------------------------------------------------------------:|
| `gspec` (default) | Set graphics setting specified by graphics specifier *gspec*        |
| `g`               | Set graphics setting specified by integer value *gvalue*            |
| `ref`             | Create reference to a face specified by its name or index           |
| `copy`            | Copy a graphics setting from a face specified by its name or index  |
| `sgrspec`         | Set graphics setting specified by SGR parameters                    |
| `ansi`            | Construct graphics setting from ANSI Escape sequences               |

```bash
# Example

ble-color-setface region bg=60,fg=white
```

#### 2.2.1.2 List faces (v0.4)

```bash
ble-color-setface
```

When `ble-color-setface` is called without arguments, a list of the currently available faces is printed.

### 2.2.2 Face `region`

選択中の範囲を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface region bg=60,fg=white
```

### 2.2.3 Face `region_target` (v0.2)

現在のコマンドの作用範囲を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface region_target bg=153,fg=black
```

### 2.2.4 Face `region_match` (v0.3)

検索の一致範囲を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface region_match bg=55,fg=white
```

### 2.2.5 Face `region_insert` (v0.4)

一時的に挿入された挿入候補を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface region_insert fg=12,bg=252
```

### 2.2.6 Face `disabled`

キャンセルまたは未実行で一時退避されたコマンドを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface disabled fg=242
```

### 2.2.7 Face `overwrite_mode`

上書きモード・置換モードにおいて上書きされる文字を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface overwrite_mode fg=black,bg=51
```

### 2.2.8 Face `syntax_default`

構文着色において通常の文字列を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_default none
```

### 2.2.9 Face `syntax_command`

構文着色において構文上のコマンド名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_command fg=brown
```

### 2.2.10 Face `syntax_quoted`

構文着色において引用符の中身を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_quoted fg=green
```

### 2.2.11 Face `syntax_quotation`

構文着色において引用符を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_quotation fg=green,bold
```

### 2.2.12 Face `syntax_expr`

構文着色において算術式を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_expr fg=26
```

### 2.2.13 Face `syntax_error`

構文着色において構文エラーを示すのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_error bg=203,fg=231
```

### 2.2.14 Face `syntax_varname`

構文着色において変数名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_varname fg=202
```

### 2.2.15 Face `syntax_delimiter`

構文着色においてコマンドを繋ぐ記号やリダイレクションを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_delimiter bold
```

### 2.2.16 Face `syntax_param_expansion`

構文着色においてパラメータ展開やコマンド置換の括弧を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_param_expansion fg=purple
```

### 2.2.17 Face `syntax_history_expansion`

構文着色において履歴展開を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_history_expansion bg=94,fg=231
```

### 2.2.18 Face `syntax_function_name`

構文着色において関数の定義名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_function_name fg=92,bold
```

### 2.2.19 Face `syntax_comment`

構文着色においてコメントを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_comment fg=242
```

### 2.2.20 Face `syntax_glob` (v0.2)

構文着色においてグロブパターンの特殊文字を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_glob fg=198,bold
```

### 2.2.21 Face `syntax_brace` (v0.2)

構文着色においてブレース展開の括弧を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_brace fg=37,bold
```

### 2.2.22 Face `syntax_tilde` (v0.2)

構文着色においてチルダ展開を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_tilde fg=navy,bold
```

### 2.2.23 Face `syntax_document` (v0.2)

構文着色においてヒアドキュメントの内容を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_document fg=94
```

### 2.2.24 Face `syntax_document_begin` (v0.2)

構文着色においてヒアドキュメントの開始・終了単語を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface syntax_document_begin fg=94,bold
```

### 2.2.25 Face `command_builtin_dot`

構文着色において組み込みコマンド `.` を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_builtin_dot fg=red,bold
```

### 2.2.26 Face `command_builtin`

構文着色においてその他の組み込みコマンドを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_builtin fg=red
```

### 2.2.27 Face `command_alias`

構文着色においてエイリアスを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_alias fg=teal
```

### 2.2.28 Face `command_function`

構文着色において関数名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_function fg=92
```

### 2.2.29 Face `command_file`

構文着色においてファイルのコマンドを表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_file fg=green
```

### 2.2.30 Face `command_keyword`

構文着色においてシェルの予約語を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_keyword fg=blue
```

### 2.2.31 Face `command_jobs`

構文着色においてコマンド文脈でジョブ指定を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_jobs fg=red
```

### 2.2.32 Face `command_directory`

構文着色においてコマンド文脈でディレクトリ名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface command_directory fg=26,underline
```

### 2.2.33 Face `filename_directory`

構文着色においてディレクトリ名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_directory underline,fg=26
```

### 2.2.34 Face `filename_directory_sticky` (v0.3)

構文着色において sticky ビットを持つディレクトリ名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_directory_sticky underline,fg=white,bg=26
```

### 2.2.35 Face `filename_link`

構文着色においてシンボリックリンクの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_link underline,fg=teal
```

### 2.2.36 Face `filename_orphan` (v0.3)

構文着色において指し示す先のないシンボリックリンクの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_orphan           underline,fg=teal,bg=224
```

### 2.2.37 Face `filename_setuid` (v0.3)

構文着色において setuid 属性のついたファイルの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_setuid           underline,fg=black,bg=220
```

### 2.2.38 Face `filename_setgid` (v0.3)

構文着色において setgid 属性のついたファイルの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_setgid           underline,fg=black,bg=191
```

### 2.2.39 Face `filename_executable`

構文着色において実行属性のついたファイルの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_executable underline,fg=green
```

### 2.2.40 Face `filename_other`

構文着色においてその他のファイルの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_other underline
```

### 2.2.41 Face `filename_socket` (v0.2)

構文着色においてソケット名を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_socket underline,fg=cyan,bg=black
```

### 2.2.42 Face `filename_pipe` (v0.2)

構文着色において名前付きパイプの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_pipe underline,fg=lime,bg=black
```

### 2.2.43 Face `filename_character` (v0.2)

構文着色において文字デバイスの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_character underline,fg=white,bg=black
```

### 2.2.44 Face `filename_block` (v0.2)

構文着色においてブロックデバイスの名前を表示するのに使われる描画設定です。

```bash
# default
ble-color-setface filename_block underline,fg=yellow,bg=black
```

### 2.2.45 Face `filename_warning` (v0.2)

構文着色においてファイル名についての警告がある時に使われる描画設定です。

```bash
# default
ble-color-setface filename_warning underline,fg=red
```

### 2.2.46 Face `filename_url` (v0.4)

構文着色においてURLの形式をした単語に描画設定です。

```bash
# default
ble-color-setface filename_url underline,fg=blue
```

### 2.2.47 Face `filename_ls_colors` (v0.3)

構文着色において設定変数 filename_ls_colors による着色に追加する描画設定です。

```bash
# default
ble-color-setface filename_ls_colors underline
```

### 2.2.48 Face `varname_array` (v0.4)

値が設定されていない変数名の描画設定です。

```bash
# default
ble-color-setface varname_unset fg=124
```

### 2.2.49 Face `varname_export` (v0.4)

環境変数名 (属性 `-x`) の描画設定です。

```bash
# default
ble-color-setface varname_export fg=200,bold
```

### 2.2.50 Face `varname_array` (v0.4)

配列変数名 (属性 `-a`) の描画設定です。

```bash
ble-color-setface varname_array fg=orange,bold
```

### 2.2.51 Face `varname_hash` (v0.4)

辞書変数名 (属性 `-A`) の描画設定です。

```bash
# default
ble-color-setface varname_hash fg=70,bold
```

### 2.2.52 Face `varname_number` (v0.4)

整数属性 (`-i`) を持つ変数名の描画設定です。
算術式内部での変数名にも用いられます。

```bash
# default
ble-color-setface varname_number fg=64
```

### 2.2.53 Face `varname_readonly` (v0.4)

読み取り専用属性 (`-r`) を持つ変数名の描画設定です。

```bash
# default
ble-color-setface varname_readonly fg=200
```

### 2.2.54 Face `varname_transform` (v0.4)

大文字 (`-u`)・小文字 (`-l`)・頭文字属性 (`-c`) を持つ変数名の描画設定です。

```bash
# default
ble-color-setface varname_transform fg=29,bold
```

### 2.2.55 Face `varname_empty` (v0.4)

値が空文字列の変数名の描画設定です。

```bash
# default
ble-color-setface varname_empty fg=31
```

### 2.2.56 Face `varname_expr` (v0.4)

算術式を含む変数名の描画設定です。
算術式に於いて整数以外の内容を持つ変数名に用いられます。

```bash
# default
ble-color-setface varname_expr fg=92,bold
```

## 2.3 Settings related to layout and rendering

### 2.3.1 Bleopt `tab_width` (Empty/Integer) (v0.2)

```bash
# default
bleopt tab_width=
```

This option sets the displayed width of tabs on the screen.
When the empty value is specified, the default value from terminfo `tput it` is used.

### 2.3.2 Bleopt `emoji_width` (Empty/Integer) (v0.2)

```bash
# default
bleopt emoji_width=2
```

This option sets the displayed width of emoji on your terminal.
If the value is empty, the default width based on Unicode East_Asian_Width property is used.
The value should be set in accordance of the behavior of your terminal
because this value is used to calculate the coordinates and layouts in ble.sh.

### 2.3.3 Bleopt `term_index_colors` (Arithmetic) (v0.3)

```bash
# default
bleopt term_index_colors='256'   # If TERM == [xk]term*|*256color on loading ble.sh
bleopt term_index_colors='88'    # If TERM == *88color            on loading ble.sh
bleopt term_index_colors=        # Otherwise
```

When this option has an integer value,
the terminal is assumed to support the color settings with the escape sequences <kbd>SGR(38;5;ColorIndex)</kbd> and <kbd>SGR(48;5;ColorIndex)</kbd>.
The value specifies the number of available colors.
When this option is empty or `0`,
the terminal is considered not to support the color specification by the color index.
The default value is set by a guess based on `TERM`.

### 2.3.4 Bleopt `term_true_colors` (Empty/colon/semicolon) (v0.4)

```bash
# default
bleopt term_true_colors=semicolon
```

The value `semicolon` implies that the terminal supports the color setting with the escape sequences of the form <kbd>SGR(38;2;R;G;B)</kbd>.
The value `colon` implies that the terminal supports the form <kbd>SGR(38:2:R:G:B)</kbd>.
The empty value implies that the terminal does not support 24 bit color specification.
In this case, `ble.sh` reduces colors to represent it with the closest colors in 256, 88, 16 or 8 colors based on the terminal color support.
The default value is `semicolon`. The 24 bit colors are not reduced (if any 24 bit colors are specified for faces).

### 2.3.5 Bleopt `filename_ls_colors` (v0.3)

```bash
# default
bleopt filename_ls_colors=
```

With this option, the filename highlighting can be configured with `LS_COLORS` format.

```bash
# Example
bleopt filename_ls_colors="$LS_COLORS"
```

The value is a colon-separated list of specifiers of the form `key=value`.
SGR parameters can be specified to *value*.
The following table summarizes the supported *key*, and corresponding faces overwritten by this setting.
When `filename_ls_colors` contains these settings, the setting of the corresponding face is overridden and ignored.
Only the pattern of the form `*.ext` is supported for filename patterns.
If the filename matches with several patterns, such as `*.tar.gz` and `*.gz`, the longer specification is selected.
Unrecognized *key* is just ignored.

| *key* | Corresponding face          |
|:-----:|:---------------------------:|
| `di`  | `filename_directory`        |
| `st`  | `filename_directory_sticky` |
| `ln`  | `filename_link`             |
| `or`  | `filename_orphan`           |
| `fi`  | `filename_other`            |
| `su`  | `filename_setuid`           |
| `sg`  | `filename_setgid`           |
| `ex`  | `filename_executable`       |
| `cd`  | `filename_characater`       |
| `pi`  | `filename_pipe`             |
| `so`  | `filename_socket`           |
| `bd`  | `filename_block`            |
| `*.`*ext* | `filename_other` (files which have the extension *ext*) |

## 2.4 Settings related to notifications

### 2.4.1 Bleopt `edit_abell` (Empty/Non-empty)

The options `edit_abell` and `edit_vbell` control the behavior of the widget `bell`.
When `edit_abell` has a non-empty value, the audible bell is enabled,
i.e., the control character <kbd>BEL</kbd> (0x07) is sent to standard error.
Defaultly the audible bell is enabled.
The audible bell can be disabled by the following example.

```bash
# default
bleopt edit_abell=1

# Example (disable audible bell)
bleopt edit_abell=
```

### 2.4.2 Bleopt `edit_vbell` (Empty/Non-empty)

When this option has a non-empty value, the visual bell is enabled.
Defaultly the visual bell is disabled.

```bash
# default
bleopt edit_vbell=

# Example (enable visual bell)
bleopt edit_vbell=1
```

### 2.4.3 Bleopt `vbell_default_message`

This option specifies the default message of the visual bell.

```bash
# default
bleopt vbell_default_message=' Wuff, -- Wuff!! '

# Example
bleopt vbell_default_message=' BEL '
```

### 2.4.4 Bleopt `vbell_duration` (Arithmetic)

This option specifies the time duration of showing the visual bell. The unit is millisecond.

```bash
# default
bleopt vbell_duration=2000

# Example
bleopt vbell_duration=3000
```

### 2.4.5 Bleopt `vbell_align` (v0.3)

This option controls the position of the visual bell. The value is one of `left`, `center` and `right`.

```bash
# default
bleopt vbell_duration=right

# Example
bleopt vbell_duration=left
```

### 2.4.6 Face `vbell`

This face specifies the graphics setting for the visual bell.

```bash
# default
ble-color-setface vbell reverse
```

### 2.4.7 Face `vbell_flash`

This face specifies the initial graphics setting for the visual bell.

```bash
# default
ble-color-setface vbell_flash reverse,fg=green
```

### 2.4.8 Face `vbell_erase`

This face specifies the graphics setting to erase the visual bell.

```bash
# default
ble-color-setface vbell_erase bg=252
```

----
[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| **§2 Color**
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
