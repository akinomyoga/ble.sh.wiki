[ [[日本語|説明書-§2-描画]] | **English** ] ≫
Manual [<span></span>[[§1 Intro|Manual-§1-Introduction]]
| **§2 Color**
| [[§3 Bind|Manual-§3-Key-Binding]]
| [[§4 Edit|Manual-§4-Editing]]
| [[§5 Emacs|Manual-§5-Emacs-Mode]]
| [[§6 Vim|Manual-§6-Vim-Mode]]
| [[§7 Comp|Manual-§7-Completion]]
| [[§8 Misc|Manual-§8-Miscellaneous]]
| [[Index|Manual-Index]]]

# 2. Graphics settings

## 2.1 Graphics specifier (<i>gspec</i>)

The graphics specifier (<i>gspec</i>) is a string which describes a style of the graphic rendition such as highlighting, underline and other text decorations.
<i>gspec</i> is a list of single specifiers separated by comma.
A single specifier has one of the following forms.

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
| `none`      | No attribute (preceding attributes are ignored)                                 |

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

| Color name     | Color space     | Arguments                                                                                          |
|:--------------:|:---------------:|:---------------------------------------------------------------------------------------------------|
| `I`            | 256 index color | I is an integer in the range 0-255 (16 basic colors + 6x6x6 RGB cube + 24 grayscale)               |
| `#RGB`         | RGB             | R, G, and B are 1-digit hexadecimal numbers                                                        |
| `#RRGGBB`      | RGB             | RR, GG, and BB are 2-digit hexadecimal numbers                                                     |
| `rgb:R/G/B`    | RGB             | each of R, G, and B is an integer in the range 0-255 or a percentile in the range 0%-100%          |
| `cmy:C/M/Y`    | CMY             | each of C, M, and Y is an integer in the range 0-255 or a percentile in the range 0%-100%          |
| `cmyk:C/M/Y/K` | CMYK            | each of C, M, Y, and K is a decimal number in the range 0-255 or a percentile in the range 0%-100% |
| `hsl:H/S%/L%`  | HSL             | H is an integer (with modulo 360), and S and L are integers in the range 0-100                     |
| `hsb:H/S%/B%`  | HSB, HSV        | H is an integer (with modulo 360), and S and B are integers in the range 0-100                     |
| `%<alias>`     | (alias)         | `<alias>` is the name of a color alias set up by `ble/color/alias/set <alias> <name>`              |

For example, <i>gspec</i> `bg=black,fg=white,bold,underline` reprensents a graphic rendition of "underlined white bold characters on the black background".

### Terminal capabilities

To correctly render the styles such as `italic`, `blink`, `strike`, etc.,
your terminal (and terminal multiplexer if any) needs to support the feature.
If you want to use the feature, you can find another terminal that supports it
or consult with the developer of the terminal.

If you are using `tmux`, you need to set the tmux option `default-terminal`
(i.e., the default value for the environment variable `TERM`) to `tmux-256color` or `xterm-256color`.
you can put the following line in `.tmux.conf` to enable all the feature:

```sh
# .tmux.conf

# Option 1: set default TERM as tmux-256color
set-option -g default-terminal tmux-256color

# Option 2: set default TERM as xterm-256color
set-option -g default-terminal xterm-256color
```

## 2.2 Face (<i>face</i>)

A face (<i>face</i>) is a named graphic setting for which a <i>gspec</i> can be assigned.
Various faces are used in ble.sh to draw various texts with syntax highlighting, etc.

### 2.2.1 Function `ble-face`<sup><a id="fn-ble-face" href="#user-content-fn-ble-face">†</a><a id="fn-ble-color-setface" href="#user-content-fn-ble-color-setface">†</a></sup>

#### 2.2.1.1 Set face

```bash
ble-face FACEPAT=[TYPE:]SPEC
ble-face -s FACEPAT [TYPE:]SPEC

# ble-0.3 or before
ble-color-setface FACE=GSPEC
```

This command can be used to set up graphics settings for faces specified by `FACEPAT`.
`FACEPAT` can contain a wildcard character `@`,
which matches with an arbitrary non-empty string,
to set multiple faces at once.
The prefix `TYPE`, which is available in ble-0.4 or later, can be used to select the type of the graphics specification.

| `TYPE`            | `SPEC`                                                              |
|:-----------------:|:-------------------------------------------------------------------:|
| `gspec` (default) | Set graphics setting specified by graphics specifier *gspec*        |
| `g`               | Set graphics setting specified by integer value *gvalue*            |
| `ref`             | Create reference to a face specified by its name or index           |
| `copy`            | Copy a graphics setting from a face specified by its name or index  |
| `sgrspec`         | Set graphics setting specified by SGR parameters                    |
| `ansi`            | Construct graphics setting from ANSI Escape sequences               |

```bash
# Example

ble-face region='bg=60,fg=231'
```
#### 2.2.1.2 Define new faces (v0.4)

```bash
ble-face FACE:=[TYPE:]SPEC
ble-face -d FACE [TYPE:]SPEC
```

New faces can be defined by users.
`FACE` specifies the new face name.
The wildcard `@` cannot be used in `FACE`.
`[TYPE:]SPEC` specifies the default setting.
When the face is already defined, this has no effect.

#### 2.2.1.3 Show settings of faces (v0.4)

```bash
ble-face [-u | --color[=WHEN]]... [FACEPAT...]
```

This command prints the current state of the specified faces.
When no faces are specified, the state of all the currently-defined faces are printed.
When `-u` option is specified, only the faces that have different values from the default are shown.
The `--color[=WHEN]` option can be used to control the highlighting of output.
When `--color` or `--color=always` is used, the output is always highlighted.
When `--color=never` is used, the output will never be highlighted.
When `--color=auto` is used, the output is highlighted when the standard output is a terminal device.
The default behavior is `--color=auto`.

#### 2.2.1.4 Reset faces (v0.4)

```bash
ble-face -r [FACEPAT...]
```

This resets the specified faces to the default state.
When no faces are specified, all the faces will be reset.

## 2.3 Basic faces

In this section, basic faces are explained.
Other faces are defined by modules, which are described in the corresponding sections.

### 2.3.1 Face `region`<sup><a id="face-region" href="#user-content-face-region">†</a></sup>

The face for the selection.

```bash
# default
ble-face region='bg=60,fg=231'
```

### 2.3.2 Face `region_target` (v0.2)<sup><a id="face-region_target" href="#user-content-face-region_target">†</a></sup>

The face for the affected region of the current command.

```bash
# default
ble-face region_target='bg=153,fg=black'
```

### 2.3.3 Face `region_match` (v0.3)<sup><a id="face-region_match" href="#user-content-face-region_match">†</a></sup>

The face for the matched range of searches.

```bash
# default
ble-face region_match='bg=55,fg=231'
```

### 2.3.4 Face `region_insert` (v0.4)<sup><a id="face-region_insert" href="#user-content-face-region_insert">†</a></sup>

The face for the temporarily inserted texts for dabbrev and menu-completion.

```bash
# default
ble-face region_insert='fg=27,bg=254'
```

### 2.3.5 Face `disabled`<sup><a id="face-disabled" href="#user-content-face-disabled">†</a></sup>

The face for the inactive or suspended texts such as cancelled commands.

```bash
# default
ble-face disabled='fg=242'
```

### 2.3.6 Face `overwrite_mode`<sup><a id="face-overwrite_mode" href="#user-content-face-overwrite_mode">†</a></sup>

The face for the character which will be overwritten by the next input.

```bash
# default
ble-face overwrite_mode='fg=black,bg=51'
```

### 2.3.7 Face `syntax_default`<sup><a id="face-syntax_default" href="#user-content-face-syntax_default">†</a></sup>

The default face for the syntax highlighting.

```bash
# default
ble-face syntax_default=none
```

### 2.3.8 Face `syntax_command`<sup><a id="face-syntax_command" href="#user-content-face-syntax_command">†</a></sup>

The default face for the commands.

```bash
# default
ble-face syntax_command='fg=brown'
```

### 2.3.9 Face `syntax_quoted`<sup><a id="face-syntax_quoted" href="#user-content-face-syntax_quoted">†</a></sup>

The face for the content of the quotation.

```bash
# default
ble-face syntax_quoted='fg=green'
```

### 2.3.10 Face `syntax_quotation`<sup><a id="face-syntax_quotation" href="#user-content-face-syntax_quotation">†</a></sup>

The face for the quotation marks.

```bash
# default
ble-face syntax_quotation='fg=green,bold'
```

### 2.3.11 Face `syntax_escape` (v0.4)<sup><a id="face-syntax_escape" href="#user-content-face-syntax_escape">†</a></sup>

The face for the escape of the form `\?`.

```bash
# default
ble-face syntax_escape='fg=magenta'
```

### 2.3.12 Face `syntax_expr`<sup><a id="face-syntax_expr" href="#user-content-face-syntax_expr">†</a></sup>

The face for the arithmetic expressions.

```bash
# default
ble-face syntax_expr='fg=33'
```

### 2.3.13 Face `syntax_error`<sup><a id="face-syntax_error" href="#user-content-face-syntax_error">†</a></sup>

The face for the syntax errors.

```bash
# default
ble-face syntax_error='bg=203,fg=231'
```

### 2.3.14 Face `syntax_varname`<sup><a id="face-syntax_varname" href="#user-content-face-syntax_varname">†</a></sup>

The face for the variable names.

```bash
# default
ble-face syntax_varname='fg=202'
```

### 2.3.15 Face `syntax_delimiter`<sup><a id="face-syntax_delimiter" href="#user-content-face-syntax_delimiter">†</a></sup>

The face for the delimiters such as `;`, `&`, pipes and redirections.

```bash
# default
ble-face syntax_delimiter=bold
```

### 2.3.16 Face `syntax_param_expansion`<sup><a id="face-syntax_param_expansion" href="#user-content-face-syntax_param_expansion">†</a></sup>

The face for the parameter expansions.

```bash
# default
ble-face syntax_param_expansion='fg=133'
```

### 2.3.17 Face `syntax_history_expansion`<sup><a id="face-syntax_history_expansion" href="#user-content-face-syntax_history_expansion">†</a></sup>

The face for the history expansions.

```bash
# default
ble-face syntax_history_expansion='bg=94,fg=231'
```

### 2.3.18 Face `syntax_function_name`<sup><a id="face-syntax_function_name" href="#user-content-face-syntax_function_name">†</a></sup>

The face for the function names in the function definition.

```bash
# default
ble-face syntax_function_name='fg=99,bold'
```

### 2.3.19 Face `syntax_comment`<sup><a id="face-syntax_comment" href="#user-content-face-syntax_comment">†</a></sup>

The face for the comments.

```bash
# default
ble-face syntax_comment='fg=242'
```

### 2.3.20 Face `syntax_glob` (v0.2)<sup><a id="face-syntax_glob" href="#user-content-face-syntax_glob">†</a></sup>

The face for the operators in glob patterns.

```bash
# default
ble-face syntax_glob='fg=198,bold'
```

### 2.3.21 Face `syntax_brace` (v0.2)<sup><a id="face-syntax_brace" href="#user-content-face-syntax_brace">†</a></sup>

The face for the brace expansions.

```bash
# default
ble-face syntax_brace='fg=37,bold'
```

### 2.3.22 Face `syntax_tilde` (v0.2)<sup><a id="face-syntax_tilde" href="#user-content-face-syntax_tilde">†</a></sup>

The face for the tilde expansions.

```bash
# default
ble-face syntax_tilde='fg=63,bold'
```

### 2.3.23 Face `syntax_document` (v0.2)<sup><a id="face-syntax_document" href="#user-content-face-syntax_document">†</a></sup>

The face for the contents of the here documents.

```bash
# default
ble-face syntax_document='fg=100'
```

### 2.3.24 Face `syntax_document_begin` (v0.2)<sup><a id="face-syntax_document_begin" href="#user-content-face-syntax_document_begin">†</a></sup>

The face for the ending words of the here documents.

```bash
# default
ble-face syntax_document_begin='fg=100,bold'
```

### 2.3.25 Face `command_builtin_dot`<sup><a id="face-command_builtin_dot" href="#user-content-face-command_builtin_dot">†</a></sup>

The face for the builtin command `.` (dot) in command highlighting.

```bash
# default
ble-face command_builtin_dot='fg=red,bold'
```

### 2.3.26 Face `command_builtin`<sup><a id="face-command_builtin" href="#user-content-face-command_builtin">†</a></sup>

The face for the other builtin commands in command highlighting.

```bash
# default
ble-face command_builtin='fg=red'
```

### 2.3.27 Face `command_alias`<sup><a id="face-command_alias" href="#user-content-face-command_alias">†</a></sup>

The face for the aliases in command highlighting.

```bash
# default
ble-face command_alias='fg=teal'
```

### 2.3.28 Face `command_function`<sup><a id="face-command_function" href="#user-content-face-command_function">†</a></sup>

The face for the function names in command highlighting.

```bash
# default
ble-face command_function='fg=99'
```

### 2.3.29 Face `command_file`<sup><a id="face-command_file" href="#user-content-face-command_file">†</a></sup>

The face for the file commands in command highlighting.

```bash
# default
ble-face command_file='fg=green'
```

### 2.3.30 Face `command_keyword`<sup><a id="face-command_keyword" href="#user-content-face-command_keyword">†</a></sup>

The face for the keywords in command highlighting.

```bash
# default
ble-face command_keyword='fg=blue'
```

### 2.3.31 Face `command_jobs`<sup><a id="face-command_jobs" href="#user-content-face-command_jobs">†</a></sup>

The face for the job specs in command highlighting.

```bash
# default
ble-face command_jobs='fg=red'
```

### 2.3.32 Face `command_directory`<sup><a id="face-command_directory" href="#user-content-face-command_directory">†</a></sup>

The face for the directory names in command highlighting.

```bash
# default
ble-face command_directory='fg=33,underline'
```

### 2.3.33 Face `command_suffix` (v0.4)<sup><a id="face-command_suffix" href="#user-content-face-command_suffix">†</a></sup>

The face for the filenames matching suffix sabbrevs in command highlighting.

```bash
# default
ble-face command_suffix='fg=231,bg=28'
```

### 2.3.34 Face `command_suffix_new` (v0.4)<sup><a id="face-command_suffix_new" href="#user-content-face-command_suffix_new">†</a></sup>

The face for the non-existent filenames matching suffix sabbrevs in command highlighting.

```bash
# default
ble-face command_suffix_new='fg=231,bg=124'
```

### 2.3.35 Face `argument_option` (v0.4)<sup><a id="face-argument_option" href="#user-content-face-argument_option">†</a></sup>

The face for the option names such as `-h` and `--help`.

```bash
# default
ble-face argument_option='fg=teal'
```

### 2.3.36 Face `argument_error` (v0.4)<sup><a id="face-argument_error" href="#user-content-face-argument_error">†</a></sup>

The face for the errors of the command-line arguments.

```bash
# default
ble-face argument_error='fg=black,bg=225
```

### 2.3.37 Face `filename_directory`<sup><a id="face-filename_directory" href="#user-content-face-filename_directory">†</a></sup>

The face for the directory names in filename highlighting.

```bash
# default
ble-face filename_directory='underline,fg=33'
```

### 2.3.38 Face `filename_directory_sticky` (v0.3)<sup><a id="face-filename_directory_sticky" href="#user-content-face-filename_directory_sticky">†</a></sup>

The face for the directory with sticky bits in filename highlighting.

```bash
# default
ble-face filename_directory_sticky='underline,fg=231,bg=26'
```

### 2.3.39 Face `filename_link`<sup><a id="face-filename_link" href="#user-content-face-filename_link">†</a></sup>

The face for the symbolic links in filename highlighting.

```bash
# default
ble-face filename_link='underline,fg=teal'
```

### 2.3.40 Face `filename_orphan` (v0.3)<sup><a id="face-filename_orphan" href="#user-content-face-filename_orphan">†</a></sup>

The face for the dangling symbolic links in filename highlighting.

```bash
# default
ble-face filename_orphan='underline,fg=16,bg=224'
```

### 2.3.41 Face `filename_setuid` (v0.3)<sup><a id="face-filename_setuid" href="#user-content-face-filename_setuid">†</a></sup>

The face for the files with the `setuid` bit in filename highlighting.

```bash
# default
ble-face filename_setuid='underline,fg=black,bg=220'
```

### 2.3.42 Face `filename_setgid` (v0.3)<sup><a id="face-filename_setgid" href="#user-content-face-filename_setgid">†</a></sup>

The face for the files with the `segid` bit in filename highlighting.

```bash
# default
ble-face filename_setgid='underline,fg=black,bg=191'
```

### 2.3.43 Face `filename_executable`<sup><a id="face-filename_executable" href="#user-content-face-filename_executable">†</a></sup>

The face for the executable files in filename highlighting

```bash
# default
ble-face filename_executable='underline,fg=green'
```

### 2.3.44 Face `filename_other`<sup><a id="face-filename_other" href="#user-content-face-filename_other">†</a></sup>

The default face for the files in filename highlighting.

```bash
# default
ble-face filename_other=underline
```

### 2.3.45 Face `filename_socket` (v0.2)<sup><a id="face-filename_socket" href="#user-content-face-filename_socket">†</a></sup>

The face for the sockets in filename highlighting.

```bash
# default
ble-face filename_socket='underline,fg=cyan,bg=black'
```

### 2.3.46 Face `filename_pipe` (v0.2)<sup><a id="face-filename_pipe" href="#user-content-face-filename_pipe">†</a></sup>

The face for the named pipes in filename highlighting.

```bash
# default
ble-face filename_pipe='underline,fg=lime,bg=black'
```

### 2.3.47 Face `filename_character` (v0.2)<sup><a id="face-filename_character" href="#user-content-face-filename_character">†</a></sup>

The face for the character devices in filename highlighting.

```bash
# default
ble-face filename_character='underline,fg=231,bg=black'
```

### 2.3.48 Face `filename_block` (v0.2)<sup><a id="face-filename_block" href="#user-content-face-filename_block">†</a></sup>

The face for the block devices in filename highlighting.

```bash
# default
ble-face filename_block='underline,fg=yellow,bg=black'
```

### 2.3.49 Face `filename_warning` (v0.2)<sup><a id="face-filename_warning" href="#user-content-face-filename_warning">†</a></sup>

The face for the filenames with warnings in filename highlighting.

```bash
# default
ble-face filename_warning='underline,fg=red'
```

### 2.3.50 Face `filename_url` (v0.4)<sup><a id="face-filename_url" href="#user-content-face-filename_url">†</a></sup>

The face for the URLs in filename highlighting.

```bash
# default
ble-face filename_url='underline,fg=blue'
```

### 2.3.51 Face `filename_ls_colors` (v0.3)<sup><a id="face-filename_ls_colors" href="#user-content-face-filename_ls_colors">†</a></sup>

The additional graphic attributes for the bleopt variable `filename_ls_colors` in filename highlighting.

```bash
# default
ble-face filename_ls_colors=underline
```

### 2.3.52 Face `varname_unset` (v0.4)<sup><a id="face-varname_unset" href="#user-content-face-varname_unset">†</a></sup>

The face for the unset variable names in variable name highlighting.

```bash
# default
ble-face varname_unset='fg=245'
```

### 2.3.53 Face `varname_export` (v0.4)<sup><a id="face-varname_export" href="#user-content-face-varname_export">†</a></sup>

The face for the environment variables (with attribute `-x`) in variable name highlighting.

```bash
# default
ble-face varname_export='fg=200,bold'
```

### 2.3.54 Face `varname_array` (v0.4)<sup><a id="face-varname_array" href="#user-content-face-varname_array">†</a></sup>

The face for the array names (with attribute `-a`) in variable name highlighting.

```bash
ble-face varname_array='fg=orange,bold'
```

### 2.3.55 Face `varname_hash` (v0.4)<sup><a id="face-varname_hash" href="#user-content-face-varname_hash">†</a></sup>

The face for the hash table names (with attribute `-A`) in variable name highlighting.

```bash
# default
ble-face varname_hash='fg=70,bold'
```

### 2.3.56 Face `varname_number` (v0.4)<sup><a id="face-varname_number" href="#user-content-face-varname_number">†</a></sup>

The face for the integer variables (with attribute `-i`) in variable name highlighting.

```bash
# default
ble-face varname_number='fg=64'
```

### 2.3.57 Face `varname_readonly` (v0.4)<sup><a id="face-varname_readonly" href="#user-content-face-varname_readonly">†</a></sup>

The face for the readonly variables (with attribute `-r`) in variable name highlighting.

```bash
# default
ble-face varname_readonly='fg=200'
```

### 2.3.58 Face `varname_transform` (v0.4)<sup><a id="face-varname_transform" href="#user-content-face-varname_transform">†</a></sup>

The face for the variables with uppercase attribute (`-u`), lowercase attribute (`-l`) or capitalization attribute (`-c`) in variable name highlighting.

```bash
# default
ble-face varname_transform='fg=29,bold'
```

### 2.3.59 Face `varname_empty` (v0.4)<sup><a id="face-varname_empty" href="#user-content-face-varname_empty">†</a></sup>

The face for the empty variables in variable name highlighting.

```bash
# default
ble-face varname_empty='fg=31'
```

### 2.3.60 Face `varname_expr` (v0.4)<sup><a id="face-varname_expr" href="#user-content-face-varname_expr">†</a></sup>

The face for the variable names in arithmetic expressions whose contents are arithmetic expressions.

```bash
# default
ble-face varname_expr='fg=99,bold'
```

### 2.3.61 Face `varname_new` (v0.4)<sup><a id="face-varname_new" href="#user-content-face-varname_new">†</a></sup>

The face for the unset variable name on the left-hand side of an assignment.

```bash
# default
ble-face varname_new='fg=34'
```

## 2.4 Settings related to layout and rendering

### 2.4.1 Bleopt `tab_width` (Empty/Integer) (v0.2)<sup><a id="bleopt-tab_width" href="#user-content-bleopt-tab_width">†</a></sup>

```bash
# default
bleopt tab_width=
```

This option sets the displayed width of tabs on the screen.
When the empty value is specified, the default value from terminfo `tput it` is used.

### 2.4.2 Bleopt `char_width_version` (Version) (v0.4)<sup><a id="bleopt-char_width_version" href="#user-content-bleopt-char_width_version">†</a></sup>

```bash
# default
bleopt char_width_version=auto
```

This option specifies the Unicode version that char width determination bases on.
When `auto` is specified, `ble.sh` automatically tests the behavior of the terminal on startup and try to determine the appropriate version.
Supported versions are `4.1`, `5.0`, `5.2`, `6.0`, `6.1`, `6.2`, `6.3`, `7.0`, `8.0`, `9.0`, `10.0`, `11.0`, `12.0`, `12.1`, `13.0`, and `14.0`.
The default value is `auto`.

### 2.4.3 Bleopt `emoji_width` (Empty/Integer) (v0.2)<sup><a id="bleopt-emoji_width" href="#user-content-bleopt-emoji_width">†</a></sup>

```bash
# default
bleopt emoji_width=2
```

This option sets the displayed width of emoji on your terminal.
If the value is empty, the default width based on Unicode `East_Asian_Width` property is used.
The value should be set in accordance of the behavior of your terminal
because this value is used to calculate the coordinates and layouts in ble.sh.

### 2.4.4 Bleopt `emoji_version` (Version) (v0.4)<sup><a id="bleopt-emoji_version" href="#user-content-bleopt-emoji_version">†</a></sup>

```bash
# default
bleopt emoji_version=14.0
```

This options sets the version of Unicode Emoji to specify the set of emoji code points.
Since the set of emoji depends on the Emoji verion, the Emoji version that your terminal supports needs to be specified.
Currently available values are `0.6`, `0.7`, `1.0`, `2.0`, `3.0`, `4.0`, `5.0`, `11.0`, `12.0`, `12.1`, `13.0`, `13.1`, and `14.0`.

### 2.4.5 Bleopt `emoji_opts` (opts) (v0.4)<sup><a id="bleopt-emoji_opts" href="#user-content-bleopt-emoji_opts">†</a></sup>

```bash
# default
bleopt emoji_opts=ri
```

This option specifies a colon-separated list of emoji features supported by the terminal.
The field `ri` means `Regional_Indicator`.
The fields `tpvs` and `epvs` mean text-presentation variation selector (TPVS/VS15/U+FE0E)
and emoji-presentation variation selector (EPVS/VS16/U+FE0F), respectively.
The field `zwj` means ZERO-WIDTH JOINER.
The field `unqualified` means that unqualified emoji sequences are also treated as emojis.
The field `min=U+XXXX`, where `XXXX` is a hexcode, means that only emojis that have codes larger or equal to `XXXX` are treated as emojis.

### 2.4.6 Bleopt `grapheme_cluster` (Empty/Enumerate) (v0.4)<sup><a id="bleopt-grapheme_cluster" href="#user-content-bleopt-grapheme_cluster">†</a></sup>

```bash
# default
bleopt grapheme_cluster=extended
```

This option specifies the type of the supported grapheme cluster of the terminal.
The empty string indicates that the terminal does not support the grapheme clusters.
The values `extended` and `legacy` indicate that the terminal supports the extended and legacy grapheme clusters, respectively.


### 2.4.7 Bleopt `canvas_winch_action` (Enumerate) (v0.4)<sup><a id="bleopt-canvas_winch_action" href="#user-content-bleopt-canvas_winch_action">†</a></sup>

```bash
# default
bleopt canvas_winch_action=redraw-here
```

This option controls the behavior when `ble.sh` receives `SIGWINCH`.
When the value `redraw-safe` is specified, `ble.sh` redraws the new prompt starting from the line of the current cursor position.
When the value `redraw-prev` is specified, `ble.sh` tries to go to the beginning of the current prompt and overwrite the current one.
This is similar to the behavior of GNU Readline.
This possibly erases the output of the previous command
because `ble.sh` tries to go to the beginning of the current prompt assuming that the number of lines of the prompt does not change on the terminal resize.
When the value `redraw-here` is specified, `ble.sh` tries to determine the number of lines that can be safely erased and go to the beginning of the safe lines before the redraw.
This is the default behavior.  In principle, this can also erase the previous outputs,
but it would be supposed to be rarely happen as far as the text reflowing of the terminal behaves in a reasonable way.
When the value `clear` is specified, the terminal content is erased and the new prompt will be drawn at the top of the terminal.
The previous terminal contents including the command outputs will be lost.

### 2.4.8 Bleopt `term_index_colors` (Enumerate/Arithmetic) (v0.3)<sup><a id="bleopt-term_index_colors" href="#user-content-bleopt-term_index_colors">†</a></sup>

```bash
# default (v0.4 or later)
bleopt term_index_colors=auto

# default (v0.3)
bleopt term_index_colors='256'   # If TERM == [xk]term*|*256color on loading ble.sh
bleopt term_index_colors='88'    # If TERM == *88color            on loading ble.sh
bleopt term_index_colors=        # Otherwise
```

This option specifies the number of index colors that `ble.sh` uses to set foreground and background colors of terminals.
When the index colors are enabled,
the terminal is supposed to support the color settings
with the escape sequences <kbd>SGR(38;5;ColorIndex)</kbd> and <kbd>SGR(48;5;ColorIndex)</kbd>.

- When this option has the value `auto`, the number of index colors are determined based on the terminfo database and the shell variable `TERM` on the startup of `ble.sh`:
  the result is `256` if `TERM` matches `[xk]term*|*256color`,
  `88` if `TERM` matches `*88color`,
  or otherwise the result of `tput colors`.
- Otherwise the value is evaluated as an arithmetic expression.

When the result is 256, the index colors are assumed to be xterm 256-color palette (16 basic + 6x6x6 color cube + 24 gray scale).
When the result is 88, the index colors are assumed to be xterm 88-color palette (16 basic + 4x4x4 color cube + 8 gray scale).
When the result is 0, `ble.sh` will never use the index colors to set colors.
When the result is other integers, the value specifies the maximum available index.

### 2.4.9 Bleopt `term_true_colors` (Empty/colon/semicolon) (v0.4)<sup><a id="bleopt-term_true_colors" href="#user-content-bleopt-term_true_colors">†</a></sup>

```bash
# default
bleopt term_true_colors=semicolon
```

The value `semicolon` implies that the terminal supports the color setting with the escape sequences of the form <kbd>SGR(38;2;R;G;B)</kbd>.
The value `colon` implies that the terminal supports the form <kbd>SGR(38:2:R:G:B)</kbd>.
The empty value implies that the terminal does not support 24 bit color specification.
In this case, `ble.sh` reduces colors to represent it with the closest colors in 256, 88, 16 or 8 colors based on the terminal color support.
The default value is `semicolon`. The 24 bit colors are not reduced (if any 24 bit colors are specified for faces).

### 2.4.10 Bleopt `filename_ls_colors` (v0.3)<sup><a id="bleopt-filename_ls_colors" href="#user-content-bleopt-filename_ls_colors">†</a></sup>

```bash
# default
bleopt filename_ls_colors=
```

With this option, the filename highlighting can be configured with `LS_COLORS` format.

```bash
# Example - import settings from LS_COLORS
bleopt filename_ls_colors="$LS_COLORS"

# Example - set special colors for specific extensions
bleopt filename_ls_colors='*.tar=91:*.gz=91:*.bz2=91:*.lzma=91:*.xz=91:*.zst=91'
```

The value is a colon-separated list of specifiers of the form `key=value`.
SGR parameters can be specified to *value*.
The following table summarizes the supported *key*, and corresponding faces overwritten by this setting.
When the value `target` is specified to the key `ln`, the graphic attributes of a symbolic link is determined by the target file.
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
| `*`*suffix* <br/> `*.`*ext* <br/> `.`*ext* (deprecate form)                                          | `filename_other` (files with the suffix *suffix* or the extension *ext*) |
| `*.readline-colored-completion-prefix` <br/> `.readline-colored-completion-prefix` (deprecated form) | `menu_complete_match`                                                    |

### 2.4.11 Bleopt `highlight_syntax` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-highlight_syntax" href="#user-content-bleopt-highlight_syntax">†</a></sup>

```bash
# default
bleopt highlight_syntax=1
```

When a non-empty value is set, highlighting based on shell syntax is activated.

### 2.4.12 Bleopt `highlight_filename` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-highlight_filename" href="#user-content-bleopt-highlight_filename">†</a></sup>

```bash
# default
bleopt highlight_filename=1
```

When a non-empty value is set, highlighting based on the filename and command name is enabled as a part of the syntax highlighting.
The syntax highlighting needs to be activated by `bleopt highlight_syntax`.

### 2.4.13 Bleopt `highlight_variable` (Empty/Non-empty) (v0.4)<sup><a id="bleopt-highlight_variable" href="#user-content-bleopt-highlight_variable">†</a></sup>

```bash
# default
bleopt highlight_variable=1
```

When a non-empty value is set, highlighting based on the variable type is enabled as a part of the syntax highlighting.
The syntax highlighting needs to be activated by `bleopt highlight_syntax`.

### 2.4.14 Bleopt `highlight_timeout_sync` (Arithmetic/Empty) (v0.4)<sup><a id="bleopt-highlight_timeout_sync" href="#user-content-bleopt-highlight_timeout_sync">†</a></sup>

```bash
# default
bleopt highlight_timeout_sync=500
```

This setting controls the timeout for the pathname expansions performed in the foreground syntax highlighting.
When the word contains a glob pattern that takes a long time to evaluate the pathname expansion,
the foreground syntax highlighting based on the filename is deferred to the background syntax highlighting based on this setting.
The value specifies the timeout duration in milliseconds.
When the value is empty, the timeout is disabled.

### 2.4.15 Bleopt `highlight_timeout_async` (Arithmetic/Empty) (v0.4)<sup><a id="bleopt-highlight_timeout_async" href="#user-content-bleopt-highlight_timeout_async">†</a></sup>

```bash
# default
bleopt highlight_timeout_async=5000
```

This setting controls the timeout for the pathname expansions performed in the background syntax highlighting.
When the word contains a glob pattern that takes a long time to evaluate the pathname expansion,
the background syntax highlighting based on the filename is canceled based on this setting.
The value specifies the timeout duration in milliseconds.
When the value is empty, the timeout is disabled.

### 2.4.16 Bleopt `syntax_eval_polling_interval` (Arithmetic/Empty) (v0.4)<sup><a id="bleopt-syntax_eval_polling_interval" href="#user-content-bleopt-syntax_eval_polling_interval">†</a></sup>

```bash
# default
bleopt syntax_eval_polling_interval=50
```

This setting controls the interval of the user-input checking for the user-input cancellation of the pathname expansions for the syntax highlighting.
The value specifies the interval in milliseconds.
When the value is empty, the interval `100` is used.

### 2.4.17 Bleopt `highlight_eval_word_limit` (Arithmetic/Empty) (v0.4)<sup><a id="bleopt-highlight_eval_word_limit" href="#user-content-bleopt-highlight_eval_word_limit">†</a></sup>

```bash
# default
bleopt highlight_eval_word_limit=200
```

This setting limits the number of expanded words to process in highlighting a
single grammatical word.  When this setting is set to an empty string, the
number of expanded words to process is unlimited.

### 2.4.18 Bleopt `slow_path` (colon-separated dirpath patterns) (v0.4)<sup><a id="bleopt-slow_path" href="#user-content-bleopt-slow_path">†</a></sup>

```bash
# default
bleopt slow_path=

# example
bleopt slow_path=/mnt/smb:/mnt/samba:/run/user/*/gvfs/smb-share*
```

This setting specifies the list of glob patterns of the directory paths that
should be excluded from the filename detection and highlighting by the file
type.  The default value is empty.  The paths to slow network filesystems and
other slow paths can be specified.  The directories specified to this setting
is assumed to exist without actually checking the existence.  The paths to
subdirectories and files under the specified paths are also treated as slow
paths.

### 2.4.19 Bleopt `color_scheme` (Enumerate) (v0.4)<sup><a id="bleopt-color_scheme" href="#user-content-bleopt-color_scheme">†</a></sup>

```bash
# default
bleopt color_scheme=default
```

If this option is set to a non-empty value, it specifies a preset graphic
styles for basic faces.  The supported schemes are found in the subdirectory
[`contrib/scheme`](https://github.com/akinomyoga/blesh-contrib/tree/master/scheme).

## 2.5 Settings related to notifications

### 2.5.1 Bleopt `edit_bell` (Colon-separated list)<sup><a id="bleopt-edit_bell" href="#user-content-bleopt-edit_bell">†</a></sup>

The option `edit_bell` controls the behavior of the `bell` in the line editing
by a colon-separated list of values. When `abell`, `vbell`, and `visual` are
contained, the audible bells, the visible bells, and the visual bells are
enabled.  The audible bell sends <kbd>BEL</kbd> (0x07) to the terminal.  The
visible bell is the GNU-Screen style bell and shows the message on the terminal
display.  The visual bell flashes the terminal screen by turning on
<kbd>DECSCNM</kbd> in a short moment.

The old settings `edit_vbell` and `edit_abell` for ble-0.3 should be updated to
use `edit_bell`.

```bash
# default
bleopt edit_bell=abell # ble >= 0.4
bleopt edit_abell=1    # ble < 0.3
bleopt edit_vbell=     # ble < 0.3

# Example (disable audible bell and enable visible bell)
bleopt edit_bell=vbell
```

### 2.5.2 Bleopt `vbell_default_message`<sup><a id="bleopt-vbell_default_message" href="#user-content-bleopt-vbell_default_message">†</a></sup>

This option specifies the default message of the visible bell.

```bash
# default
bleopt vbell_default_message=' Wuff, -- Wuff!! '

# Example
bleopt vbell_default_message=' BEL '
```

### 2.5.3 Bleopt `vbell_duration` (Arithmetic)<sup><a id="bleopt-vbell_duration" href="#user-content-bleopt-vbell_duration">†</a></sup>

This option specifies the time duration of showing the visible bell. The unit is millisecond.

```bash
# default
bleopt vbell_duration=2000

# Example
bleopt vbell_duration=3000
```

### 2.5.4 Bleopt `vbell_align` (Colon-separated list) (v0.3)<sup><a id="bleopt-vbell_align" href="#user-content-bleopt-vbell_align">†</a></sup>

This option controls the position of the visible bell with a colon-separated
list of values.  The values `left`, `center`, and `right` control the
horizontal position, where the default is `right`.  When the value `panel` (>=
v0.4) is specified, the visible bell is shown below the command line within the
line-editor interface as far as the line editor is active in the current
context.

```bash
# default
bleopt vbell_align=right

# Example
bleopt vbell_align=left
```

### 2.5.5 Face `vbell`<sup><a id="face-vbell" href="#user-content-face-vbell">†</a></sup>

This face specifies the graphics setting for the visible bell.

```bash
# default
ble-face vbell=reverse
```

### 2.5.6 Face `vbell_flash`<sup><a id="face-vbell_flash" href="#user-content-face-vbell_flash">†</a></sup>

This face specifies the initial graphics setting for the visible bell.

```bash
# default
ble-face vbell_flash='reverse,fg=green'
```

### 2.5.7 Face `vbell_erase`<sup><a id="face-vbell_erase" href="#user-content-face-vbell_erase">†</a></sup>

This face specifies the graphics setting to erase the visible bell.

```bash
# default
ble-face vbell_erase='bg=252'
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
| [[Index|Manual-Index]]]
