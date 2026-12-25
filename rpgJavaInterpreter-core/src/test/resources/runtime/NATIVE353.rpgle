      * NATIVE353: calls NATIVE354 twice, run by
      * NativeRuntimeTest.procedureCallInRtProgram, which expects the same
      * output on both runtimes. NATIVE354 exits in RT mode (it stays
      * active), so its *INZSR subroutine runs at the first call only
      * (INZ shown once), although it calls a procedure: before jariko
      * issue 1009 the old runtime counted *INZSR as not run at the end of
      * the procedure, and ran it at both calls.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 17 = a string of 17, INZ = initial value: the name of the program);
      * C = code; CALL = call of a program; SETON LR = end of program.
     DPGM              S             17    INZ('runtime/NATIVE354')
     C                   CALL      PGM
     C                   CALL      PGM
     C                   SETON                                        LR
