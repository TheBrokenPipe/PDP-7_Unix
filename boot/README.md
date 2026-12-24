# Warm Boot
Before running the warm boot, set ACCUMULATOR switches 14-17 (rightmost 4
switches) to a number 0 to 9 for loading system from tracks 180 + number. By
default, have ACCUMULATOR all down to load system from track 180.

To load, set ADDRESS to `017740` and read the warm boot tape, or key in the
following program and execute:

```
017740  707141  dscs
017741  770000  -4096
017742  707124  dslw
017743  750000  cla
017744  707142  dslm
017745  750004  las
017746  517762  and o17
017747  660710  alss 8
017750  257763  xor o300000
017751  707104  dsld
017752  217764  lac o2000
017753  707144  dsls
017754  707121  dssf
017755  617754  jmp .-1
017756  707132  dsrs
017757  741100  spa
017760  740040  hlt
017761  600100  jmp 0100
017762  000017  o17
017763  300000  o300000
017764  002000  o2000
```
