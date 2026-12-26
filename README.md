# PDP-7 Unix

## Boot

A pre-made disk image [`unix.dsk`](./unix.dsk) can be booted. Refer to the
warm boot procedure in [`boot`](./boot/) for booting the disk. This UNIX
build from printed sources is missing at least 7 programs, two of which are
known to be `b` (B compiler) and `tmg` (TMGL compiler).

My reconstructions of missing source files are in
[`reconstructed`](./reconstructed), which fills the missing sources for `b`
and `tmg`. [`unix_full.dsk`](./unix_full.dsk) includes the reconstructed
sources as well as binaries. Use this disk image for a fuller PDP-7 UNIX
experience.

## Files

The source files were printed in 3 batches:

### System (Kernel)
- [`s1.s`](src/sys/s1.s)
- [`s2.s`](src/sys/s2.s)
- [`s3.s`](src/sys/s3.s)
- [`s4.s`](src/sys/s4.s)
- [`s5.s`](src/sys/s5.s)
- [`s6.s`](src/sys/s6.s)
- [`s7.s`](src/sys/s7.s)
- [`s8.s`](src/sys/s8.s)
- [`s9.s`](src/sys/s9.s)
- [`snm`](src/sys/snm) (name guessed, `nm` output of kernel)
- [`sop.s`](src/sys/sop.s)
- [`maksys.s`](src/sys/maksys.s)
- [`trysys.s`](src/sys/trysys.s)

### Characters (Font)
- [`cas.s`](src/char/cas.s)
- [`cc`](src/char/cc) (name guessed, capital and numeric characters)
- [`cl`](src/char/cl) (name guessed, lower case characters)
- [`cs`](src/char/cs) (name guessed, special characters)

### Programs
- [`adm.s`](src/source/adm.s)
- [`ald.s`](src/source/ald.s)
- [`apr.s`](src/source/apr.s)
- [`as.s`](src/source/as.s)
- [`bl.s`](src/source/bl.s)
- [`bc.s`](src/source/bc.s)
- [`bi.s`](src/source/bi.s)
- [`cat.s`](src/source/cat.s)
- [`check.s`](src/source/check.s)
- [`chown.s`](src/source/chown.s) (name based on handwriting, title is `chowner`)
- [`chmod.s`](src/source/chmod.s) (name based on handwriting, title is `chmode`)
- [`cp.s`](src/source/cp.s)
- [`chrm.s`](src/source/chrm.s)
- [`db.s`](src/source/db.s)
- [`dmabs.s`](src/source/dmabs.s)
- [`ds.s`](src/source/ds.s)
- [`dsksav.s`](src/source/dsksav.s)
- [`dskres.s`](src/source/dskres.s)
- [`dskio.s`](src/source/dskio.s)
- [`dsw.s`](src/source/dsw.s)
- [`init.s`](src/source/init.s)
- [`ind.b`](src/source/ind.b)
- [`lcase.b`](src/source/lcase.b)
- [`ed1.s`](src/source/ed1.s)
- [`ed2.s`](src/source/ed2.s)
- [`fop.s`](src/source/fop.s)
- [`ln.s`](src/source/ln.s)
- [`ls.s`](src/source/ls.s)
- [`moo.s`](src/source/moo.s)
- [`nm.s`](src/source/nm.s)
- [`op.s`](src/source/op.s)
- [`p1.s`](src/source/p1.s)
- [`p2.s`](src/source/p2.s)
- [`p3.s`](src/source/p3.s)
- [`p4.s`](src/source/p4.s)
- [`p5.s`](src/source/p5.s)
- [`pd.s`](src/source/pd.s)
- [`psych.s`](src/source/psych.s)
- [`rm.s`](src/source/rm.s)
- [`rn.s`](src/source/rn.s)
- [`roff.s`](src/source/roff.s)
- [`salv.s`](src/source/salv.s)
- [`sh.s`](src/source/sh.s)
- [`st1.s`](src/source/st1.s)
- [`st2.s`](src/source/st2.s)
- [`st3.s`](src/source/st3.s)
- [`st4.s`](src/source/st4.s)
- [`st5.s`](src/source/st5.s)
- [`st6.s`](src/source/st6.s)
- [`st7.s`](src/source/st7.s)
- [`stat.s`](src/source/stat.s)
- [`tm.s`](src/source/tm.s)
- [`t1.s`](src/source/t1.s)
- [`t2.s`](src/source/t2.s)
- [`t3.s`](src/source/t3.s)
- [`t4.s`](src/source/t4.s)
- [`t5.s`](src/source/t5.s)
- [`t6.s`](src/source/t6.s)
- [`t7.s`](src/source/t7.s)
- [`t8.s`](src/source/t8.s)
- [`ttt1.s`](src/source/ttt1.s)
- [`ttt2.s`](src/source/ttt2.s)
- [`un.s`](src/source/un.s)

The third batch, the UNIX programs, were bound in two notebooks, sections
and their files are listed below (note some sections are empty, suggesting
that those pages were removed):

### Unix Book I

| Section | Files |
| --- |--- |
| 1 | [`adm.s`](src/source/adm.s) |
| 2 | [`ald.s`](src/source/ald.s) |
| 3 | [`apr.s`](src/source/apr.s) |
| 4 | [`as.s`](src/source/as.s) |
| 5 |  |
| 6 | [`bl.s`](src/source/bl.s) [`bc.s`](src/source/bc.s) [`bi.s`](src/source/bi.s) |
| 7 | [`cat.s`](src/source/cat.s) |
| 8 | [`check.s`](src/source/check.s) |
| 9 | [`chown.s`](src/source/chown.s) |
| 10 | [`chmod.s`](src/source/chmod.s) |
| 11 | [`cp.s`](src/source/cp.s) |
| 12 | [`chrm.s`](src/source/chrm.s) |
| 13 | [`db.s`](src/source/db.s) |
| 14 | [`dmabs.s`](src/source/dmabs.s) |
| 15 |  |
| 16 | [`ds.s`](src/source/ds.s) |
| 17 | [`dsksav.s`](src/source/dsksav.s) [`dskres.s`](src/source/dskres.s) [`dskio.s`](src/source/dskio.s) |
| 18 | [`dsw.s`](src/source/dsw.s) |
| 19 | [`init.s`](src/source/init.s) |
| 20 | [`ind.b`](src/source/ind.b) |
| 21 | [`lcase.b`](src/source/lcase.b) |
| 22 |  |
| 23 |  |
| (blanks) next - loose | [`ed1.s`](src/source/ed1.s) [`ed2.s`](src/source/ed2.s) |

### Unix Book II

| Section | Files |
| --- |--- |
| 1 | [`fop.s`](src/source/fop.s) |
| 2 | [`ln.s`](src/source/ln.s) |
| 3 | [`ls.s`](src/source/ls.s) |
| 4 | [`moo.s`](src/source/moo.s) |
| 5 | [`nm.s`](src/source/nm.s) |
| 6 |  |
| 7 | [`op.s`](src/source/op.s) |
| 8 | [`p1.s`](src/source/p1.s) [`p2.s`](src/source/p2.s) [`p3.s`](src/source/p3.s) [`p4.s`](src/source/p4.s) [`p5.s`](src/source/p5.s) |
| 9 | [`pd.s`](src/source/pd.s) |
| 10 | [`psych.s`](src/source/psych.s) |
| 11 | [`rm.s`](src/source/rm.s) |
| 12 | [`rn.s`](src/source/rn.s) |
| 13 | [`roff.s`](src/source/roff.s) |
| 14 | [`salv.s`](src/source/salv.s) |
| 15 | [`sh.s`](src/source/sh.s) |
| 16 |  |
| 17 | [`st1.s`](src/source/st1.s) [`st2.s`](src/source/st2.s) [`st3.s`](src/source/st3.s) [`st4.s`](src/source/st4.s) [`st5.s`](src/source/st5.s) [`st6.s`](src/source/st6.s) [`st7.s`](src/source/st7.s) |
| 18 | [`stat.s`](src/source/stat.s) |
| 19 | [`tm.s`](src/source/tm.s) |
| 20 | [`t1.s`](src/source/t1.s) [`t2.s`](src/source/t2.s) [`t3.s`](src/source/t3.s) [`t4.s`](src/source/t4.s) [`t5.s`](src/source/t5.s) [`t6.s`](src/source/t6.s) [`t7.s`](src/source/t7.s) [`t8.s`](src/source/t8.s) |
| 21 |  |
| 22 | [`ttt1.s`](src/source/ttt1.s) [`ttt2.s`](src/source/ttt2.s) |
| 23 | [`un.s`](src/source/un.s) |

## Filesystem Layout

```
inode   path                    mode   owner links   size
---------------------------------------------------------
4       dd                      drwr-     -1     9     72
3       dd/system               drwr-     -1     2    424
1       dd/system/core          -rwrw     -1     1      0
6       dd/system/ttyin         sr---     -1     1      0
7       dd/system/keyboard      sr---     -1     1      0
8       dd/system/pptin         sr-r-     -1     1      0
11      dd/system/ttyout        s-w--     -1     1      0
12      dd/system/display       s-w--     -1     1      0
13      dd/system/pptout        s-w-w     -1     1      0
17      dd/system/password      -rw--     -1     1     20
18      dd/system/adm           -rwr-     -1     1    729
19      dd/system/ald           -rwr-     -1     1    230
20      dd/system/apr           -rwr-     -1     1    874
21      dd/system/as            -rwr-     -1     1   1018
22      dd/system/cas           -rwr-     -1     1   1024
23      dd/system/cat           -rwr-     -1     1    268
24      dd/system/check         -rwr-     -1     1    321
25      dd/system/chmod         -rwr-     -1     1     71
26      dd/system/chown         -rwr-     -1     1     71
27      dd/system/chrm          -rwr-     -1     1     46
28      dd/system/cp            -rwr-     -1     1    105
29      dd/system/db            -rwr-     -1     1   1170
30      dd/system/dmabs         -rwr-     -1     1    229
31      dd/system/ds            -rwr-     -1     1    498
32      dd/system/dskres        -rwr-     -1     1     92
33      dd/system/dsksav        -rwr-     -1     1     92
34      dd/system/dsw           -rwr-     -1     1     41
35      dd/system/ed            -rwr-     -1     1   1126
36      dd/system/ind           -rwr-     -1     1    691
37      dd/system/init          -rwr-     -1     1    300
38      dd/system/lcase         -rwr-     -1     1    632
39      dd/system/ln            -rwr-     -1     2    113
link    dd/system/link          dd/system/ln
40      dd/system/ls            -rwr-     -1     2    313
link    dd/system/list          dd/system/ls
41      dd/system/maksys        -rwr-     -1     1     78
42      dd/system/moo           -rwr-     -1     1    567
43      dd/system/nm            -rwr-     -1     1    347
44      dd/system/pd            -rwr-     -1     1     58
45      dd/system/pool          -rwr-     -1     1    901
46      dd/system/psych         -rwr-     -1     1   1140
47      dd/system/rm            -rwr-     -1     1     31
48      dd/system/rn            -rwr-     -1     1     63
49      dd/system/roff          -rwr-     -1     1    832
50      dd/system/salv          -rwr-     -1     1    283
51      dd/system/sh            -rwr-     -1     1    386
52      dd/system/st            -rwr-     -1     1   3014
53      dd/system/stat          -rwr-     -1     1    100
54      dd/system/tm            -rwr-     -1     1     79
55      dd/system/trysys        -rwr-     -1     1     40
56      dd/system/ttt           -rwr-     -1     2   1383
link    dd/system/dt            dd/system/ttt
57      dd/system/un            -rwr-     -1     1     53
58      dd/sys                  drwrw     -1     2    120
59      dd/sys/maksys.s         -rwrw     -1     1    410
60      dd/sys/s1.s             -rwrw     -1     1   1236
61      dd/sys/s2.s             -rwrw     -1     1   1944
62      dd/sys/s3.s             -rwrw     -1     1   2049
63      dd/sys/s4.s             -rwrw     -1     1   2002
64      dd/sys/s5.s             -rwrw     -1     1   1566
65      dd/sys/s6.s             -rwrw     -1     1   1960
66      dd/sys/s7.s             -rwrw     -1     1   1832
67      dd/sys/s8.s             -rwrw     -1     1   1494
68      dd/sys/s9.s             -rwrw     -1     1    577
69      dd/sys/snm              -rwrw     -1     1   2404
70      dd/sys/sop.s            -rwrw     -1     1    645
71      dd/sys/trysys.s         -rwrw     -1     1    191
72      dd/char                 drwrw     -1     2     48
73      dd/char/cas.s           -rwrw     -1     1   2553
74      dd/char/cc              -rwrw     -1     1    718
75      dd/char/cl              -rwrw     -1     1    564
76      dd/char/cs              -rwrw     -1     1    596
77      dd/source               drwrw     -1     2    520
78      dd/source/adm.s         -rwrw     -1     1   3666
79      dd/source/ald.s         -rwrw     -1     1   1337
80      dd/source/apr.s         -rwrw     -1     1   4009
81      dd/source/as.s          -rwrw     -1     1   5500
82      dd/source/bl.s          -rwrw     -1     1   1019
83      dd/source/bc.s          -rwrw     -1     1   1571
84      dd/source/bi.s          -rwrw     -1     1   2079
85      dd/source/cat.s         -rwrw     -1     1    746
86      dd/source/check.s       -rwrw     -1     1   1731
87      dd/source/chown.s       -rwrw     -1     1    394
88      dd/source/chmod.s       -rwrw     -1     1    393
89      dd/source/cp.s          -rwrw     -1     1    533
90      dd/source/chrm.s        -rwrw     -1     1    229
91      dd/source/db.s          -rwrw     -1     1   6718
92      dd/source/dmabs.s       -rwrw     -1     1   1392
93      dd/source/ds.s          -rwrw     -1     1   2836
94      dd/source/dsksav.s      -rwrw     -1     1    108
95      dd/source/dskres.s      -rwrw     -1     1    108
96      dd/source/dskio.s       -rwrw     -1     1    389
97      dd/source/dsw.s         -rwrw     -1     1    195
98      dd/source/init.s        -rwrw     -1     1   1583
99      dd/source/ind.b         -rwrw     -1     1    224
100     dd/source/lcase.b       -rwrw     -1     1    185
101     dd/source/ed1.s         -rwrw     -1     1   4034
102     dd/source/ed2.s         -rwrw     -1     1   2782
103     dd/source/fop.s         -rwrw     -1     1   3820
104     dd/source/ln.s          -rwrw     -1     1    614
105     dd/source/ls.s          -rwrw     -1     1   1459
106     dd/source/moo.s         -rwrw     -1     1   3070
107     dd/source/nm.s          -rwrw     -1     1   1154
108     dd/source/op.s          -rwrw     -1     1    611
109     dd/source/p1.s          -rwrw     -1     1   1378
110     dd/source/p2.s          -rwrw     -1     1   1366
111     dd/source/p3.s          -rwrw     -1     1    846
112     dd/source/p4.s          -rwrw     -1     1   1082
113     dd/source/p5.s          -rwrw     -1     1   1058
114     dd/source/pd.s          -rwrw     -1     1    306
115     dd/source/psych.s       -rwrw     -1     1   1641
116     dd/source/rm.s          -rwrw     -1     1    158
117     dd/source/rn.s          -rwrw     -1     1    320
118     dd/source/roff.s        -rwrw     -1     1   4982
119     dd/source/salv.s        -rwrw     -1     1   1827
120     dd/source/sh.s          -rwrw     -1     1   2176
121     dd/source/st1.s         -rwrw     -1     1   1421
122     dd/source/st2.s         -rwrw     -1     1   1237
123     dd/source/st3.s         -rwrw     -1     1   1012
124     dd/source/st4.s         -rwrw     -1     1   1438
125     dd/source/st5.s         -rwrw     -1     1    409
126     dd/source/st6.s         -rwrw     -1     1   1992
127     dd/source/st7.s         -rwrw     -1     1    996
128     dd/source/stat.s        -rwrw     -1     1    577
129     dd/source/tm.s          -rwrw     -1     1    328
130     dd/source/t1.s          -rwrw     -1     1    376
131     dd/source/t2.s          -rwrw     -1     1   2205
132     dd/source/t3.s          -rwrw     -1     1   1476
133     dd/source/t4.s          -rwrw     -1     1    666
134     dd/source/t5.s          -rwrw     -1     1    664
135     dd/source/t6.s          -rwrw     -1     1    995
136     dd/source/t7.s          -rwrw     -1     1    812
137     dd/source/t8.s          -rwrw     -1     1    405
138     dd/source/ttt1.s        -rwrw     -1     1   3805
139     dd/source/ttt2.s        -rwrw     -1     1   2943
140     dd/source/un.s          -rwrw     -1     1    235
141     dd/root                 drw--     -1     2     16
142     dd/ken                  drw--      0     2     24
143     dd/ken/moostat          -rwrw      0     1      0
144     dd/dmr                  drw--      1     2     24
145     dd/dmr/moostat          -rwrw      1     1      0
```
