#!/usr/bin/env bash

function ble/array#push {
  eval "$1+=(\"\${@:2}\")"
}
function ble/is-function {
  declare -F "$1" &>/dev/null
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

function sub:update-heading-link {
  refact '(^#+ .*(Bleopt|設定変数) `([[:alnum:]_]+)`[^<>]*)(<sup><a id="[^"]*" href="#user-content[^"]*">†</a></sup>)?$' \
         '\1<sup><a id="bleopt-\3" href="#user-content-bleopt-\3">†</a></sup>'
  refact '(^#+ .*(Face|描画設定) `([[:alnum:]_]+)`[^<>]*)(<sup><a id="[^"]*" href="#user-content[^"]*">†</a></sup>)?$' \
         '\1<sup><a id="face-\3" href="#user-content-face-\3">†</a></sup>'
}

if ble/is-function "sub:$1"; then
  sub:"$@"
else
  exit 1
fi
