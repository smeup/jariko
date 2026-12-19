      * NATIVE124: %CHECK with a negative start. The old runtime reads the
      * base before its first character, so the program fails. Run by
      * NativeRuntimeTest.checkNegativeStart, which expects the same error
      * on both runtimes. RPG notes: see NATIVE123.
     DS                S             10    INZ('ABCDEFGHIJ')
     DI                S              3  0 INZ(-2)
     DP                S              3  0
     C                   EVAL      P = %CHECK('A':S:I)
     C                   SETON                                        LR
