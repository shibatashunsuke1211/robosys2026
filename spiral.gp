# SPDX-FileCopyrightText: 2026 Shunsuke Shibata <s23C1068BM@chibatech.ac.jp>
# SPDX-License-Identifier: BSD-3-Clause

set terminal pngcairo size 1000,800
set output 'spiral.png'

set title '3D Manipulator End-Effector Trajectory'
set xlabel 'X [mm]'
set ylabel 'Y [mm]'
set zlabel 'Z [mm]' offset -3,0

set xrange [-100:300]
set yrange [-200:200]
set zrange [0:400]

set xtics -100,100,200
set ytics -150,50,200
set ztics 0,100,400
set cbrange [0:360]

set view 65,35
set grid
set key top right
set lmargin 12

set palette defined (0 'blue', 180 'green', 360 'red')
set cblabel 'Height [mm]'

splot 'spiral.dat' using 1:2:3:3 with lines lw 4 lc palette title 'Trajectory'
