# SPDX-FileCopyrightText: 2026 Shunsuke Shibata <s23C1068BM@chibatech.ac.jp>
# SPDX-License-Identifier: BSD-3-Clause

set terminal pngcairo size 900,700
set output 'trajectory.png'

set title 'Manipulator End-Effector Trajectory'
set xlabel 'X [mm]'
set ylabel 'Y [mm]'

set xrange [-100:300]
set yrange [-200:200]
set size ratio -1
set grid
set key top right

plot 'trajectory.dat' using 1:2 with lines lw 3 lc rgb '#0072B2' title 'Trajectory'
