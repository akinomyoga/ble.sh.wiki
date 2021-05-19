# Interacton with other projects

## GNU Bash

## [oilshell/oil](https://github.com/oilshell/oil)

A Bash-compatible shell `osh` from [oilshell/oil](https://github.com/oilshell/oil) tried to run `ble.sh`.
To run `ble.sh` in `osh`, many incompatibilities and problems have been solved in oilshell/oil.
`ble.sh` have also broght many discussions in oilshell/oil.

Here I summarize the discussion made in oilshell/oil related to ble.sh.
I mark the items that have particularly interesting discussion/explanation with ★ marks.

- COMPAT [`oil#620`](https://github.com/oilshell/oil/issues/620) initially `ble.sh` was broght to oil discussions by @DanySpin97.
- CONSIS [`oil#637`](https://github.com/oilshell/oil/issues/637) the result of `type return` was different
- NYI [`oil#640`](https://github.com/oilshell/oil/issues/640) dynamic variable names in arithmetic context
- CONSIS [`oil#644`](https://github.com/oilshell/oil/issues/644) parsing of dynamic variable names in arithmetic context
- CONSIS [`oil#645`](https://github.com/oilshell/oil/issues/645) quoting associative array keys in arithmetic context
  - ★ [`oil#645` (comment)](https://github.com/oilshell/oil/issues/645#issue-577660034) Explanations on the technique
- CONSIS [`oil#646`](https://github.com/oilshell/oil/issues/646) `declare -A d=(['key']=value)` Shouldn't associative subscript quotation be mandatory?
- NYI [`oil#647`](https://github.com/oilshell/oil/issues/647) `declare -pf`, `trap -p`, etc.
  - ★ [`oil#647` (comment)](https://github.com/oilshell/oil/issues/647#issuecomment-596448821) Techniques using `declare -pf`
  - DESIGN [`oil#715`](https://github.com/oilshell/oil/issues/715) API to save shell states
- NYI [`oil#648`](https://github.com/oilshell/oil/issues/648) Recursive arithmetic evaluation
  - PR [`oil#686`](https://github.com/oilshell/oil/pull/686) Test
- NYI [`oil#649`](https://github.com/oilshell/oil/issues/649) `[[ -k /tmp ]]`
- NYI [`oil#651`](https://github.com/oilshell/oil/issues/651) `unset -v 'arr[0]'`
- CONSIS [`oil#652`](https://github.com/oilshell/oil/issues/652) Revisit 646
- PROJ [`oil#653`](https://github.com/oilshell/oil/issues/653) ★★
  Running ble.sh on Oil (summary of ble.sh related matters)
  - Wiki "[*Running ble.sh With Oil*](https://github.com/oilshell/oil/wiki/Running-ble.sh-With-Oil)"
  - [Current status](https://github.com/oilshell/oil/issues/653#issuecomment-599227422)
  - ☆ [`oil#653` (comment)](https://github.com/oilshell/oil/issues/653#issuecomment-599193601) → `oil#661`
  - ★ [`oil#653` (comment)](https://github.com/oilshell/oil/issues/653#issuecomment-600516266) Explanation on `read` and buffered read
  - ★ [`oil#653` (comment)](https://github.com/oilshell/oil/issues/653#issuecomment-605844627) Recursive arithmetic expansions / UTF-8 decoder / builtin sleep / Feature test vs version check
- DOC [`oil#654`](https://github.com/oilshell/oil/issues/654) list of redefinable builtin commands
- PR [`oil#656`](https://github.com/oilshell/oil/pull/656) `BASH_LINENO`, `FUNCNAME`
- PR [`oil#657`](https://github.com/oilshell/oil/pull/657) `${!prefix@}`
- PR [`oil#658`](https://github.com/oilshell/oil/pull/658) `${@:offset:length}`
  - BUG [`oil#688`](https://github.com/oilshell/oil/issues/688) oversight pointed out by @Crestwave
- NYI [`oil#659`](https://github.com/oilshell/oil/issues/659) `set -o emacs` initial state, behavior of `set +o emacs`
- BUG [`oil#660`](https://github.com/oilshell/oil/issues/660) `${arr[0]=1}`
- NYI [`oil#661`](https://github.com/oilshell/oil/issues/661) `declare -A dict=()`
  - ★ Three different state of Bash variables
- NYI [`oil#662`](https://github.com/oilshell/oil/issues/662) `trap --`, `eval --`
- Wiki "[*How Interactive Shells Work - How ble.sh Works*](https://github.com/oilshell/oil/wiki/How-Interactive-Shells-Work#how-blesh-works)"
  - [`oil#693`](https://github.com/oilshell/oil/issues/693) Incremental update of terminal contents
- PROJ [`oil#663`](https://github.com/oilshell/oil/issues/663) ★★
  API for interactive user interface
  - ★ [`oil#663` (comment)](https://github.com/oilshell/oil/issues/663#issuecomment-602147298)
    Explanation of pull-push / concurrency / shell-parser in ble.sh.
    Bash syntaxes that ble.sh gave up to correctly highlight.
  - ★ [`oil#663` (comment)](https://github.com/oilshell/oil/issues/663#issuecomment-605750813)  Explanation on hook API
- ERRMSG [`oil#664`](https://github.com/oilshell/oil/issues/664)
- PR [`oil#665`](https://github.com/oilshell/oil/pull/665) Test `read -d delim`
  - BUG [`oil#694`](https://github.com/oilshell/oil/issues/694) Oversight in tests pointed out by @Crestwave
- PR [`oil#666`](https://github.com/oilshell/oil/pull/666) Test `mapfile, readarray`
- PR [`oil#667`](https://github.com/oilshell/oil/pull/667) Test file descriptors
- PR [`oil#668`](https://github.com/oilshell/oil/pull/668) Implement `printf %()T %*.*s`
- PR [`oil#670`](https://github.com/oilshell/oil/pull/670) Test dynamic variable names
- PR [`oil#671`](https://github.com/oilshell/oil/pull/671) Implement `declare -p`
- PR [`oil#672`](https://github.com/oilshell/oil/pull/672) Implement `exec <> 5>&- 5>&6- {fd}>file`
  - DESIGN [`oil#673`](https://github.com/oilshell/oil/issues/673) (oil-language) `{fd}<>` alternative syntaxes
  - DESIGN [`oil#674`](https://github.com/oilshell/oil/issues/674) Upper bound of file descriptors
    - ★ Consideration and discussion on how file descriptors should be managed in scripts
  - BUG [`oil#675`](https://github.com/oilshell/oil/issues/675) JSON builtin doesn't work after `oil#672`
- COMPAT [`oil#680`](https://github.com/oilshell/oil/issues/680) `trap -l` (from o`oil#644`)
- PROJ [`oil#682`](https://github.com/oilshell/oil/issues/682) Hook API
- NYI [`oil#683`](https://github.com/oilshell/oil/issues/683) `OIL_VERSION`
- [`oil#684`](https://github.com/oilshell/oil/issues/684) Other builtins such as `builtin sleep` and `readlink`
- PROJ [`oil#687`](https://github.com/oilshell/oil/issues/687) Profiling and coverage analysis
- DESIGN [`oil#689`](https://github.com/oilshell/oil/issues/689) Behavior on an empty command `""`
- NYI [`oil#690`](https://github.com/oilshell/oil/issues/690) `${var@a}`
  - DESIGN [`oil#691`](https://github.com/oilshell/oil/issues/691) (oil-language) How to retrieve the type information
- PROJ [`oil#704`](https://github.com/oilshell/oil/issues/704) Execution in subinterpreter
- BUG [`oil#705`](https://github.com/oilshell/oil/issues/705) `read` fails on empty lines
- NYI [`oil#706`](https://github.com/oilshell/oil/issues/706) Dynamic unset (★★ Summary of the behavior of each shell)
  - DESIGN [`oil#716`](https://github.com/oilshell/oil/issues/716) API related to the dynamic scoping
  - PR [`oil#718`](https://github.com/oilshell/oil/pull/718) Test case
- FYI [`oil#708`](https://github.com/oilshell/oil/issues/708) Provided information on `ble-stackdump`
- FYI [`oil#711`](https://github.com/oilshell/oil/issues/711) Provided information on `ble/util/readfile`
- PR [`oil#723`](https://github.com/oilshell/oil/pull/723) Fix redirections
- PR [`oil#724`](https://github.com/oilshell/oil/pull/724) `$((base#num))` Fix reversed digits
- PR [`oil#725`](https://github.com/oilshell/oil/pull/725) Fix empty arithmetic expressions in `${arr[@]::}`, `$(())`
- PR [`oil#726`](https://github.com/oilshell/oil/pull/726) Fix `${#BASH_SOURCE}`, `${BASH_SOURCE:offset:length}`, etc.
- NYI [`oil#727`](https://github.com/oilshell/oil/issues/727) Parentheses are needed in `1?a=1:1`
- PR [`oil#728`](https://github.com/oilshell/oil/pull/728) Support `shopt -s compat_array`
  - PR [`oil#733`](https://github.com/oilshell/oil/pull/733) Additional fix
- PR [`oil#729`](https://github.com/oilshell/oil/pull/729) Fix the problem that the result of `IFS= read -n 1 char` vanishes
- PR [`oil#730`](https://github.com/oilshell/oil/pull/730) Fix the problem that `printf %d \'` becomes an error
- PR [`oil#731`](https://github.com/oilshell/oil/pull/731) Fix the problem that the existing arrays vanishes by `declare -a arr`

```
# Issue number distributions in oil
600 ---------- 700 ----***-*-
610 ---------- 710 -*---**-*-
620 *--------- 720 ---*******
630 -------*-- 730 **
640 *---******
650 -****-****
660 *********-
670 ******----
680 *-***-****
690 **-**-----
```

## [romkatv/gitstatus](https://github.com/romkatv/gitstatus)

- 2021-05-09 [PR #235 at romkatv/gitstatus](https://github.com/romkatv/gitstatus/pull/235)

## [urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks)

- 2021-01-06 [PR #48 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/48)
- 2021-01-06 [PR #47 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/47)
- 2021-01-06 [PR #46 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/46)
- 2021-01-04 [PR #45 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/45)
- 2021-01-02 [PR #44 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/44)
- 2020-12-29 [PR #43 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/43)
- 2020-12-28 [Issue #41 at urbainvaes/fzf-marks](https://github.com/urbainvaes/fzf-marks/pull/41)

## [shellspec/shellmetrics](https://github.com/shellspec/shellmetrics)

- 2020-04-02 [PR #2 at shellspec/shellmetrics](https://github.com/shellspec/shellmetrics/pull/2)
- 2020-04-02 [PR #1 at shellspec/shellmetrics](https://github.com/shellspec/shellmetrics/pull/1)

## [alacritty/alacritty](https://github.com/alacritty/alacritty)

- 2019-07-21 [PR #2664 at alacritty/alacritty](https://github.com/alacritty/alacritty/pull/2664)

## Other projects

- 2021-05-10 [PR #341 at git-for-windows/build-extra](https://github.com/git-for-windows/build-extra/pull/341)
- 2021-05-09 [PR #2490 at msys2/MSYS2-packages](https://github.com/msys2/MSYS2-packages/pull/2490)
- 2021-04-07 [Issue #3301 at xtermjs/xterm.js](https://github.com/xtermjs/xterm.js/issues/3301)
- 2021-04-07 [Issue #3300 at xtermjs/xterm.js](https://github.com/xtermjs/xterm.js/issues/3300)
- 2021-04-06 [Issue #3293 at xtermjs/xterm.js](https://github.com/xtermjs/xterm.js/issues/3293)
- 2021-01-20 [PR #492 at scop/bash-completion](https://github.com/scop/bash-completion/pull/492)
- 2020-07-27 [PR #3 at DanySpin97/danyspin97-site](https://github.com/DanySpin97/danyspin97-site/pull/3)
