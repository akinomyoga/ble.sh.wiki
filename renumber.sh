#!/bin/bash

function renumber {
  local file=$1
  awk '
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
    mv "$file" "$file.bk" &&
    mv "$file.part" "$file"
}

renumber 説明書.md
