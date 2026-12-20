#!/bin/bash
# SPDX-FileCopyrightText: 2026 Shunsuke Shibata <s23C1068BM@chibatech.ac.jp>
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo ${1}行目のテスト失敗
        res=1
}

res=0

### 順運動学の正常な入力 ###

# 関節角度が90度の場合
out=$(echo 100 100 100 50 0 90 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 150.00 100.00 90.00" ] || ng "$LINENO"

# 関節角度がすべて0度の場合
out=$(echo 100 100 100 50 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "250.00 0.00 100.00 0.00" ] || ng "$LINENO"

# 負の関節角度の場合
out=$(echo 100 100 100 50 0 -90 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 -150.00 100.00 -90.00" ] || ng "$LINENO"

# 複数行を入力した場合
out=$(printf "100 100 100 50 0 0 0\n100 100 100 50 0 90 0\n" | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "$(printf '250.00 0.00 100.00 0.00\n100.00 150.00 100.00 90.00')" ] || ng "$LINENO"

# θ1を90度回転させた場合
out=$(echo 100 100 100 50 90 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 250.00 100.00 90.00" ] || ng "$LINENO"

# θ1からθ4までの関節角度がすべて90度の場合
out=$(echo 100 100 100 50 90 90 90 90 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "-50.00 -100.00 100.00 360.00" ] || ng "$LINENO"

# θ1を-90度回転させた場合
out=$(echo 100 100 100 50 -90 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 -250.00 100.00 -90.00" ] || ng "$LINENO"

# θ1を45度回転させた場合
out=$(echo 100 100 100 50 45 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "176.78 176.78 100.00 45.00" ] || ng "$LINENO"

# 小数の関節角度を入力した場合
out=$(echo 100 100 100 50 22.5 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "230.97 95.67 100.00 22.50" ] || ng "$LINENO"

# 小数のリンク長を入力した場合
out=$(echo 80.5 100.25 60.5 30 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "190.75 0.00 80.50 0.00" ] || ng "$LINENO"

# 異なるリンク長で関節を回転させた場合
out=$(echo 80 100 60 30 90 -90 90 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "60.00 130.00 80.00 90.00" ] || ng "$LINENO"

# θ1を450度回転させた場合
out=$(echo 100 100 100 50 450 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 250.00 100.00 450.00" ] || ng "$LINENO"

# 7個と8個の入力が混在する場合
out=$(printf "100 100 100 50 0 0 0\n100 100 100 50 90 0 0 0\n" | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "$(printf '250.00 0.00 100.00 0.00\n0.00 250.00 100.00 90.00')" ] || ng "$LINENO"

# 複数の関節を同時に回転させた場合
out=$(echo 80 100 60 30 30 30 -60 90 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "110.00 116.60 80.00 90.00" ] || ng "$LINENO"

# 正負の関節角度が打ち消し合う場合
out=$(echo 100 100 100 50 90 -90 90 -90 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "150.00 100.00 100.00 0.00" ] || ng "$LINENO"

# θ1を省略した場合と0度を指定した場合の比較
out1=$(echo 100 100 80 50 30 45 60 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
out2=$(echo 100 100 80 50 0 30 45 60 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ -n "${out1}" ] || ng "$LINENO"
[ "${out1}" = "${out2}" ] || ng "$LINENO"

# リンク長がすべて0の場合
out=$(echo 100 0 0 0 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 0.00 100.00 0.00" ] || ng "$LINENO"

# 直動関節の変位が0の場合
out=$(echo 0 100 100 50 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "250.00 0.00 0.00 0.00" ] || ng "$LINENO"

# タブ区切りで入力した場合
out=$(printf "100\t100\t100\t50\t0\t90\t0\n" | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 150.00 100.00 90.00" ] || ng "$LINENO"

# 連続した空白を含む場合
out=$(echo "  100   100  100   50  0   90  0  " | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 150.00 100.00 90.00" ] || ng "$LINENO"

# 指数表記で入力した場合
out=$(echo 1e2 1e2 1e2 5e1 0 90 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 150.00 100.00 90.00" ] || ng "$LINENO"

# θ1を180度回転させた場合
out=$(echo 100 100 100 50 180 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "-250.00 0.00 100.00 180.00" ] || ng "$LINENO"

# 直動関節の変位が負の場合
out=$(echo -50 100 100 50 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "250.00 0.00 -50.00 0.00" ] || ng "$LINENO"

# リンクを折り返して手先が原点に戻る場合
out=$(echo 0 100 50 50 0 180 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 0.00 0.00 180.00" ] || ng "$LINENO"

# 入力の末尾に改行がない場合
out=$(printf "100 100 100 50 0 90 0" | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "100.00 150.00 100.00 90.00" ] || ng "$LINENO"

# θ4のみを90度回転させた場合
out=$(echo 100 100 100 50 0 0 90 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "200.00 50.00 100.00 90.00" ] || ng "$LINENO"

# θ2のみを90度回転させた場合
out=$(echo 100 100 100 50 90 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 250.00 100.00 90.00" ] || ng "$LINENO"

# 各リンクの長さを2倍にした場合
out=$(echo 100 200 200 100 0 90 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "200.00 300.00 100.00 90.00" ] || ng "$LINENO"

# θ1とθ2の合計が等しい場合の比較
out1=$(echo 100 100 80 50 30 60 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
out2=$(echo 100 100 80 50 60 30 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ -n "${out1}" ] || ng "$LINENO"
[ "${out1}" = "${out2}" ] || ng "$LINENO"

# θ1を270度回転させた場合に負のゼロが表示されないことを確認
out=$(echo 100 100 100 50 270 0 0 0 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 -250.00 100.00 270.00" ] || ng "$LINENO"

# 丸めによってゼロになる値と負の値を区別できることを確認
out=$(echo -0.006 0 0 0 0 0 -0.004 | ./kinematics)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "0.00 0.00 -0.01 0.00" ] || ng "$LINENO"

### 順運動学の異常な入力 ###

# NaNを入力した場合
out=$(echo 100 100 nan 50 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# infを入力した場合
out=$(echo 100 100 100 50 inf 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 数値と文字が混在する場合
out=$(echo 100 100 abc 50 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 入力する数値が足りない場合
out=$(echo 100 100 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 文字を入力した場合
out=$(echo abc | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 空行を入力した場合
out=$(echo | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 入力する数値が多すぎる場合
out=$(echo 100 100 100 50 0 0 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 負の無限大を入力した場合
out=$(echo 100 100 100 50 -inf 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 入力する数値が6個の場合
out=$(echo 100 100 100 50 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 数値の途中に文字が含まれる場合
out=$(echo 100 10a0 100 50 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 正常入力の後に異常入力がある場合
out=$(printf "100 100 100 50 0 0 0\n100 100\n100 100 100 50 0 90 0\n" | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "250.00 0.00 100.00 0.00" ] || ng "$LINENO"

# 空白のみを入力した場合
out=$(printf "   \t   \n" | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 浮動小数点数の表現範囲を超える場合
out=$(echo 100 1e309 100 50 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# x座標の計算結果が表現範囲を超える場合
out=$(echo 0 1e308 1e308 0 0 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# y座標の計算結果が表現範囲を超える場合
out=$(echo 0 1e308 1e308 0 90 0 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

# 姿勢角の計算結果が表現範囲を超える場合
out=$(echo 0 1 1 1 1e308 1e308 0 | ./kinematics)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

### 標準エラー出力の確認 ###

# 数値に変換できない文字が含まれる場合
err=$(echo 100 100 abc 50 0 0 0 | ./kinematics 2>&1 >/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${err}" = "All inputs must be numbers." ] || ng "$LINENO"

# 有限でない数値が含まれる場合
err=$(echo 100 100 nan 50 0 0 0 | ./kinematics 2>&1 >/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${err}" = "All inputs must be finite." ] || ng "$LINENO"

# 計算結果が表現範囲を超えた場合のエラーメッセージ
err=$(echo 0 1e308 1e308 0 0 0 0 | ./kinematics 2>&1 >/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${err}" = "Calculation result is out of range." ] || ng "$LINENO"

# 異常入力時のエラーメッセージを確認
err=$(echo 100 100 | ./kinematics 2>&1 >/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${err}" = "7 or 8 numbers are required." ] || ng "$LINENO"

# 正常入力時にエラーメッセージが出ないことを確認
err=$(echo 100 100 100 50 0 0 0 | ./kinematics 2>&1 >/dev/null)
[ "$?" = 0 ] || ng "$LINENO"
[ "${err}" = "" ] || ng "$LINENO"

### 手先の円軌道の検証 ###

# θ3を0度から360度まで1度ずつ変化させる
# 中心(100, 0)、半径150mmの円軌道になることを確認
# 小数点以下2桁への丸めを考慮し、許容誤差を0.01mmとする
(
    set -o pipefail
    seq 0 360 |
    awk '{print 100,100,100,50,0,$1,0}' |
    ./kinematics |
    awk '
    {
        x = $1 - 100
        y = $2

        # 半径の確認
        r = sqrt(x^2 + y^2)
        error = r - 150
        if (error < 0) error = -error
        if (NF != 4 || error >= 0.01) res = 1

        # 直動関節の変位と姿勢角の確認
        if ($3 != 100 || $4 != NR-1) res = 1

        # 90度ごとの手先座標の確認
        if (NR == 1   && ($1 != 250 || $2 != 0)) res = 1
        if (NR == 91  && ($1 != 100 || $2 != 150)) res = 1
        if (NR == 181 && ($1 != -50 || $2 != 0)) res = 1
        if (NR == 271 && ($1 != 100 || $2 != -150)) res = 1
        if (NR == 361 && ($1 != 250 || $2 != 0)) res = 1

        # 外積の符号から反時計回りの回転を確認
        if (NR > 1 && px*y - py*x <= 0) res = 1

        px = x
        py = y
    }
    END {
        if (NR != 361 || res != 0) exit 1
    }'
) || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
