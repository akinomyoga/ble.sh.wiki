
# Possible preferences for the insert mode

## `SP`: magic-space / insert space
The default mapping of `SP` is `magic-space` which performs history expansion before inserting a space. If you want to have just a space without history expansion, please add the following settings.

```sh
ble-bind -m vi_insert -f 'SP' 'self-insert'
```

## `C-k`: kill-forward-line / digraphs
The default mapping of `C-k` is `vi-insert/@norepeat kill-forward-line`. If you want to input digraphs with `<C-k>{char1}{char2}`, please add the following settings:

```sh
ble-bind -m vi_insert -f 'C-k' 'vi-insert/insert-digraph'
```

## `C-o`: single-command-mode / accept-and-next

The default mapping of `C-o` is `vi-insert/single-command-mode`. If you want to execute the command and load the next history entry with `C-o`, please add the following settings:

```sh
ble-bind -m vi_insert -f 'C-o' 'vi-insert/@norepeat accept-and-next'
```

Or, maybe you like to use `accept-and-next` with `C-@` instead of `C-o`:

```sh
ble-bind -m vi_insert -f 'C-@' 'vi-insert/@norepeat accept-and-next'
```

