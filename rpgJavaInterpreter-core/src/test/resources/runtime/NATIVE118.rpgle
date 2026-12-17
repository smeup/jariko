      * NATIVE118: %SUBARR past the end of the array. NA has 5 elements;
      * %SUBARR(NA:4:3) asks for elements 4 to 6, so the program fails.
      * Run by NativeRuntimeTest.subarrOutOfRange, which expects the same
      * error on both runtimes. RPG notes: see NATIVE117.
     DNA               S              3  0 DIM(5)
     DNC               S              3  0 DIM(3)
     C                   EVAL      NC = %SUBARR(NA:4:3)
     C                   SETON                                        LR
