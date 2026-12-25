      * NATIVE122: %SCAN with a length past the end of the source. S has
      * 10 characters; %SCAN('X':S:5:I) with I = 8 asks for 12 of them, so
      * the program fails. Run by NativeRuntimeTest.scanLengthOutOfRange,
      * which expects the same error on both runtimes. RPG notes: see
      * NATIVE121.
     DS                S             10    INZ('ABCDEFGHIJ')
     DI                S              3  0 INZ(8)
     DP                S              3  0
     C                   EVAL      P = %SCAN('X':S:5:I)
     C                   SETON                                        LR
