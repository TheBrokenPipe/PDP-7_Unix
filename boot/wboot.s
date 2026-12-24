" wboot

.. = 017740

boot:
   dscs
   -4096; dslw
   cla; dslm
   las; and o17
   alss 8; xor o300000; dsld
   lac o2000; dsls
   dssf; jmp .-1
   dsrs; spa
   hlt
   jmp 0100

o17: 017
o300000: 0300000
o2000: 02000
   jmp boot " for tape
