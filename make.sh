#!/usr/bin/env bash

function ble/array#push {
  eval "$1+=(\"\${@:2}\")"
}
function ble/is-function {
  declare -F -- "$1" &>/dev/null
}

#------------------------------------------------------------------------------

TitleJP=()
NameJP=()
TitleUS=()
NameUS=()
function linkbar/register-section {
  ble/array#push TitleJP "$1"
  ble/array#push NameJP  "$2"
  ble/array#push TitleUS "$3"
  ble/array#push NameUS  "$4"
}
linkbar/register-section '§1 基本'   説明書-§1-基本               '§1 Intro' Manual-§1-Introduction   
linkbar/register-section '§2 描画'   説明書-§2-描画               '§2 Color' Manual-§2-Graphics       
linkbar/register-section '§3 束縛'   説明書-§3-キーバインディング '§3 Bind'  Manual-§3-Key-Binding    
linkbar/register-section '§4 編集'   説明書-§4-編集               '§4 Edit'  Manual-§4-Editing        
linkbar/register-section '§5 Emacs'  説明書-§5-Emacs              '§5 Emacs' Manual-§5-Emacs-Mode     
linkbar/register-section '§6 Vim'    説明書-§6-Vim                '§6 Vim'   Manual-§6-Vim-Mode       
linkbar/register-section '§7 補完'   説明書-§7-補完               '§7 Comp'  Manual-§7-Completion     
linkbar/register-section '§8 他'     説明書-§8-その他             '§8 Misc'  Manual-§8-Miscellaneous  
MaxSection=8

function sub:generate-linkbar-english {
  local I=$1

  local -a links=()
  local i
  for ((i=0;i<${#TitleJP[@]};i++)); do
    ble/array#push links "[[${TitleUS[i]}|${NameUS[i]}]]"
  done
  links[I]="**${TitleUS[I]}**"

  echo "[ [[日本語|${NameJP[I]}]] | **English** ] ≫"
  for ((i=0;i<${#TitleJP[@]};i++)); do
    if ((i==0)); then
      echo "Manual [<span></span>${links[i]}"
    else
      echo "| ${links[i]}"
    fi
  done
}

function sub:generate-english-manual {
  local i
  for ((i=0;i<${#TitleJP[@]};i++)); do
    local src=${NameJP[i]}.md
    local dst=${NameUS[i]}.md
    [[ -f $dst ]] && continue
    local linkbar=$(sub:generate-linkbar-english "$i")
    {
      echo "$linkbar" &&
        sed "/^\[ \*\*日本語\*\*/,/§$MaxSection/d" "$src" &&
        echo "$linkbar"
    } >> "$dst.part" && mv -i "$dst.part" "$dst"
  done
}

#------------------------------------------------------------------------------

function sub:update-heading-link/item {
  local key=$1 Name=$2
  refact '(^#+ .* ('"$Name"') `([-_[:alnum:]]+)`[^<>]*)(<sup><a id="[^"]*" href="#user-content[^"]*">†</a></sup>)?$' \
         '\1<sup><a id="'"$key"'-\3" href="#user-content-'"$key"'-\3">†</a></sup>'
}

function sub:update-heading-link {
  sub:update-heading-link/item bleopt 'Bleopt|設定変数'
  sub:update-heading-link/item face   'Face|描画設定'
  sub:update-heading-link/item shopt  'Shopt|Bash 設定'
  sub:update-heading-link/item rlvar  'Readline variable|Readline 変数'
  sub:update-heading-link/item shvar  'Shell variable|シェル変数'
  sub:update-heading-link/item fn     'Function|関数'

  #sub:update-heading-link/item widget 'Widget|編集関数'

  grc --color '^#+ [0-9.]+ ([^ ]*( [^ ]*)?) `.*`' | grep -v '<sup><a id=".*">.*</a></sup>$'

  grc --color=never -Wg,-o '<sup><a id="[^"]*" href="[^"]*">†' |
    sed '
      s/^\([^:]\{,\}\):[0-9]\{1,\}:<sup><a id="\([^"]*\)".*/\1:\2/
      s|^\./||
      s/\([^:]*\):\(.*\)/- [`\2`](\1#user-content-\2)/
    ' | sort | gawk '
      BEGIN {
        c_section_count = 0;
        c_section_index["bleopt"]    = c_section_count++;
        c_section_index["shopt"]     = c_section_count++;
        c_section_index["rlvar"]     = c_section_count++;
        c_section_index["face"]      = c_section_count++;
        c_section_index["fn"]        = c_section_count++;
        c_section_index["shvar"]     = c_section_count++;
        c_section_index["widget"]    = c_section_count++;
        c_section_index["backslash"] = c_section_count++;

        c_i18n["en", "sec:index"] = "Index";
        c_i18n["ja", "sec:index"] = "索引";

        c_i18n["en", "sec:index/desc"] = "\n> [!WARNING]\n> This page just lists the items described in this wiki. This is not a complete list of available items.\n";
        c_i18n["ja", "sec:index/desc"] = "\n> [!WARNING]\n> これはこの wiki で説明されている項目の索引であり、利用可能な全ての項目が含まれている訳ではありません。\n";

        c_i18n["en", "sec:backslash"] = "Named prompt sequences";
        c_i18n["en", "sec:bleopt"]    = "Blesh settings (bleopt)";
        c_i18n["en", "sec:face"]      = "Faces";
        c_i18n["en", "sec:fn"]        = "Functions";
        c_i18n["en", "sec:rlvar"]     = "Readline settings (bind set)";
        c_i18n["en", "sec:shopt"]     = "Bash settings (shopt)";
        c_i18n["en", "sec:shvar"]     = "Shell variables";
        c_i18n["en", "sec:widget"]    = "Blesh widgets";

        c_i18n["ja", "sec:backslash"] = "名前付きプロンプトシーケンス";
        c_i18n["ja", "sec:bleopt"]    = "設定変数 (bleopt)";
        c_i18n["ja", "sec:face"]      = "描画設定 (ble-face)";
        c_i18n["ja", "sec:fn"]        = "シェル関数";
        c_i18n["ja", "sec:rlvar"]     = "Readline 設定 (bind set)";
        c_i18n["ja", "sec:shopt"]     = "Bash 設定 (shopt)";
        c_i18n["ja", "sec:shvar"]     = "シェル変数";
        c_i18n["ja", "sec:widget"]    = "編集関数 (widget)";
      }

      function sections_select(lang, prefix, _, sec, name) {
        if (prefix != g_section[lang]) {
          sec = c_section_index[prefix];
          g_sec[lang] = sec;
          g_section[lang] = prefix;
          sections_print(lang, sec, "");
          sections_print(lang, sec, "## " c_i18n[lang, "sec:" prefix]);
          sections_print(lang, sec, "");
        }
      }
      function sections_print(lang, sec, line) {
        g_section_output[lang, sec] = g_section_output[lang, sec] line "\n";
      }
      function sections_save(lang, filename, _, fn_header, line, sec) {
        fn_header = "make/index-" lang "-header.txt";
        while ((getline line < fn_header) > 0)
          print line > filename;
        close(fn_header);
        print "" > filename;

        print "# " c_i18n[lang, "sec:index"] > filename;
        printf("%s", c_i18n[lang, "sec:index/desc"]) > filename;
        for (sec = 0; sec < c_section_count; sec++) {
          printf("%s", g_section_output[lang, sec]) > filename;
        }

        print "" > filename;
        print "----" > filename;
        fn_header = "make/index-" lang "-header.txt";
        while ((getline line < fn_header) > 0)
          print line > filename;
        close(fn_header);
      }

      { sub(/\.md#/, "#"); }

      /(Manual|説明書)-/ && match($0, /^- \[`(bleopt|face|fn|rlvar|shvar|shopt|widget|backslash)-/, m) {
        if (/説明書/) {
          lang = "ja";
        } else {
          lang = "en";
        }

        sections_select(lang, m[1]);
        sec = g_sec[lang];

        sub(/`bleopt-/, "`bleopt ");
        sub(/`face-/, "`ble-face ");
        sub(/`fn-/, "`function ");
        sub(/`shopt-/, "`shopt ");
        sub(/`shvar-/, "`$");
        sub(/`widget-/, "`widget ");
        $0 = gensub(/`rlvar-([^`]*)`/, "`bind '\''set \\1'\''`", 1, $0);
        $0 = gensub(/`backslash-([^`]*)`/, "`\\\\q{\\1}`", 1, $0);
        sections_print(lang, sec, $0);
        next;
      }

      {
        if (/説明書/) {
          print > "index-others-ja.md";
        } else {
          print > "index-others-en.md";
        }
      }

      END {
        sections_save("en", "Manual-Index.md");
        sections_save("ja", "説明書-索引.md");
      }
    '
}

if ble/is-function "sub:$1"; then
  sub:"$@"
else
  exit 1
fi
