      * NATIVE487: calls NATIVE486, which is then on the program stack,
      * where the Java program it calls finds it. Run by
      * NativeRuntimeTest.callsInProceduresChangingTheProgram.
      * RPG notes: see NATIVE473.
     C                   CALL      'NATIVE486'
     C                   SETON                                        LR
