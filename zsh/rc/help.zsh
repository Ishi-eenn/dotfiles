# ショートカット一覧を表示する
#   help           全部表示
#   help wez       セクション名で絞り込み (wezterm / zsh / claude / nvim, 前方一致)
#   help -s 分割   キーワードで検索
#   help -e        一覧ファイルを編集
help() {
  local sheet="$ZSHDIR/rc/cheatsheet.txt"
  local sec="" query=""

  case "$1" in
    -e) ${EDITOR:-nvim} "$sheet"; return ;;
    -s) shift; query="$*" ;;
    -h|--help) sed -n '2,6s/^#//p' "$ZSHDIR/rc/help.zsh"; return ;;
    *) sec="$1" ;;
  esac

  local line name key desc pad show=0 printed=0 found=0
  while IFS= read -r line; do
    [[ -z $line || $line == '# '* ]] && continue
    if [[ $line == '## '* ]]; then
      name=${line#'## '}
      [[ -z $sec || $name == ${sec}* ]] && show=1 || show=0
      printed=0
      continue
    fi
    (( show )) || continue
    [[ -n $query && ${line:l} != *${query:l}* ]] && continue

    key=${line%%$'\t'*} desc=${line#*$'\t'}
    if (( ! printed )); then
      print -P "\n%B%F{cyan} $name%f%b"
      printed=1 found=1
    fi
    # ${(m)#key} は全角を2として数えた表示幅
    pad=$(( 28 - ${(m)#key} )); (( pad < 1 )) && pad=1
    print -r -- "  "$'\e[33m'"$key"$'\e[0m'"${(l:pad:: :)}$desc"
  done < "$sheet"

  (( found )) || { print -u2 "該当なし"; return 1 }
  print
}
