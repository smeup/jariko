      * NATIVE248: errors of EVAL X op= x, where x calls a procedure
      * and has a division. Run by NativeRuntimeTest.
      * evalOpAssignDivisionsWithCallsErrors, which expects the same
      * output on both runtimes and that no statement is handed to the
      * old runtime but the one named below. MONITOR catches each error
      * and N (the calls of CNT) shows whether the call came first.
      * - ARR(I) /= CNT(1) with I out of the array: the old runtime
      *   reads the element before it calls CNT, so CNT is not called;
      * - X += CNT(1) / Z with Z = 0: CNT is called, then the division
      *   fails;
      * - X -= 1 / Z + CNT(1): the division fails before the call (on
      *   the old runtime, which divides before the call).
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements; 7 2 =
      * a number of 7 digits, 2 of them decimals), C = code; EVAL =
      * assignment; MONITOR ... ON-ERROR ... ENDMON = try ... catch;
      * DSPLY = displayed output; SETON LR = end of program. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype,
      * PI = its interface, VALUE = a parameter passed by value,
      * RETURN = its value).
     DARR              S              7  2 DIM(3) INZ(-7.5)
     DI                S              5  0 INZ(3)
     DX                S              7  2 INZ(-1.5)
     DZ                S              5  0 INZ(0)
     DN                S              5  0
     DCNT              PR             7  2
     DpV                              7  2 VALUE
      * Expected: -1.87 (-7.5 / 4, truncated), then N = 1
     C                   EVAL      ARR(I) /= CNT(3)
     C                   DSPLY                   ARR(3)
     C                   EVAL      I = I + 1
     C                   MONITOR
     C                   EVAL      ARR(I) /= CNT(1)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Expected: N = 2, X unchanged
     C                   MONITOR
     C                   EVAL      X += CNT(1) / Z
     C                   ON-ERROR
     C     N             DSPLY
     C                   DSPLY                   X
     C                   ENDMON
      * Expected: N still 2
     C                   MONITOR
     C                   EVAL      X -= 1 / Z + CNT(1)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
     C                   SETON                                        LR
      * CNT: counts the call, returns pV plus the count
     PCNT              B
     DCNT              PI             7  2
     DpV                              7  2 VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pV + N
     PCNT              E
