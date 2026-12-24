      * NATIVE476: calls NATIVE475, so that NATIVE475 runs as a program
      * called and is on the program stack, where the Java program it
      * calls finds it. Run by NativeRuntimeTest.callsChangingTheCaller.
      * RPG notes: see NATIVE473.
     C                   CALL      'NATIVE475'
     C                   SETON                                        LR
