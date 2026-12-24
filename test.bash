#!/bin/bash
# SPDX-FileCopyrightText: 2026 Keiji Fujie
# SPDX-License-Identifier: BSD-3-Clause
ng () {
    echo ${1}行目のテスト失敗
    res=1
}

res=0

### NORMAL INPUT ###
# 引数入力: 7行で出力される
out=$(./bigprint A)
[ "$?" = 0 ]                       || ng "$LINENO"
[ "$(echo "$out" | wc -l)" = 7 ]   || ng "$LINENO"

# -c で指定した記号が使われる
out=$(./bigprint -c '@' A)
[ "$?" = 0 ]                       || ng "$LINENO"
echo "$out" | grep -q '@'          || ng "$LINENO"
echo "$out" | grep -q '#'          && ng "$LINENO"

# 標準入力 + -c
out=$(echo AB | ./bigprint -c '@')
[ "$?" = 0 ]                       || ng "$LINENO"
echo "$out" | grep -q '@'          || ng "$LINENO"

# 全角の記号を指定しても動く
out=$(./bigprint -c '■' A)
[ "$?" = 0 ]                       || ng "$LINENO"
echo "$out" | grep -q '■'          || ng "$LINENO"

# 複数行の標準入力: 5行 × 7 = 35行
out=$(seq 5 | ./bigprint)
[ "$?" = 0 ]                       || ng "$LINENO"
[ "$(echo "$out" | wc -l)" = 35 ]  || ng "$LINENO"

# 10文字を超える入力は折り返される
out=$(./bigprint ABCDEFGHIJK)
[ "$?" = 0 ]                       || ng "$LINENO"
[ "$(echo "$out" | wc -l)" = 14 ]  || ng "$LINENO"

# 引数と標準入力が両方あるときは引数が優先
out=$(echo Z | ./bigprint A)
[ "$(echo "$out" | wc -l)" = 7 ]   || ng "$LINENO"

### STRANGE INPUT ###
# 途中まで出力せず、標準出力は空で終了ステータス1
out=$(echo "aあ" | ./bigprint 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# エラーメッセージは標準エラー出力に出る
err=$(echo "あ" | ./bigprint 2>&1 >/dev/null)
[ -n "${err}" ]   || ng "$LINENO"

# -c に2文字以上
out=$(./bigprint -c ab A 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo あいう | ./bigprint)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo | ./bigprint)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res