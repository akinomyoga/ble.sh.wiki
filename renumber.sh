#!/bin/bash

function renumber {
  local file=$1 chapter=${2:-1}
  awk -v chapter="$chapter" '
    BEGIN { v[1] = chapter - 1; }
    match($0, /^(#+)( [0-9.]+ )/, m) {
      depth = length(m[1]);

      # update counters
      v[depth]++;
      n = length(v);
      for (i = depth + 1; i <= n; i++) v[i] = 0;

      # construct heading number
      number = "";
      for (i = 1; i <= depth; i++)
        number = number v[i] ".";
      if (depth > 1) sub(/\.$/, "", number);

      new_content = m[1] " " number " " substr($0, length(m[0]) + 1);

      if (new_content != $0) {
        print "-[30;48;5;225m" $0 "[m" > "/dev/stderr";
        print "+[30;48;5;192m" new_content "[m" > "/dev/stderr";
        print new_content;
        changed = 1;
        next;
      }
    }

    { print; }

    END { if (!changed) exit(1); }
  ' "$file" > "$file.part" &&
    mv "$file" "backup/$file.bk" &&
    mv "$file.part" "$file"
}

[[ -d backup ]] || mkdir -p backup
renumber 説明書.md
renumber 説明書-§2-描画.md 2
renumber 説明書-§3-キーバインディング.md 3
renumber 説明書-§4-編集.md 4
renumber 説明書-§5-Emacs.md 5
renumber 説明書-§6-Vim.md 6
renumber 説明書-§7-補完.md 7
renumber 説明書-§8-その他.md 8

# renumber Manual-§1-Introduction  1
# renumber Manual-§2-Graphics      2
# renumber Manual-§3-Key-Binding   3
# renumber Manual-§4-Editing       4
# renumber Manual-§5-Emacs-Mode    5
# renumber Manual-§6-Vim-Mode      6
renumber Manual-§7-Completion    7
# renumber Manual-§8-Miscellaneous 8

rm -f *.part
