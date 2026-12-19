      * NATIVE246: EVAL ARR(I) -= x with I out of the numeric array (4
      * of 3 elements), where x calls a procedure. Run by
      * NativeRuntimeTest.evalOpAssignWithCallIntoNumberElementOutOfRange,
      * which expects the same output on both runtimes: the old runtime
      * reads the element before it calls CNT, so the read fails, CNT
      * is never called and N stays 1 (natively the call would come
      * first). MONITOR catches the error and shows N.
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements; 7 2 =
      * a number of 7 digits, 2 of them decimals), C = code; EVAL =
      * assignment; MONITOR ... ON-ERROR ... ENDMON = try ... catch;
      * DSPLY = displayed output; SETON LR = end of program. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype,
      * PI = its interface, VALUE = a parameter passed by value,
      * RETURN = its value).
     DPA               S              7  2 DIM(3)
     DI                S              5  0 INZ(3)
     DN                S              5  0
     DCNT              PR             7  2
     DpV                              7  2 VALUE
      * Expected: -2.25, then N = 1 after the failed statement
     C                   EVAL      PA(I) -= CNT(1.25)
     C                   DSPLY                   PA(3)
     C                   EVAL      I = I + 1
     C                   MONITOR
     C                   EVAL      PA(I) -= CNT(1.25)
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
