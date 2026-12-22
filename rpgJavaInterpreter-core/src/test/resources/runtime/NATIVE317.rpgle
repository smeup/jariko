      * NATIVE317: the new storage a CLEAR of a whole data structure
      * gives it. The storage is created by the builder callback of
      * the configuration; when that callback is the default one the
      * native runtime creates the builder it would choose without
      * calling it, a callback set by the client is called as the old
      * runtime calls it. A structure local to a procedure gets new
      * storage at every call, a copy of its initial value that the
      * old runtime makes without the callback (after the first call).
      * Run by NativeRuntimeTest.structureClearBuilder, which expects
      * the same output on both runtimes, with the default callback and
      * with a counting one (called as many times on both runtimes),
      * and the same kind of storage for ARR at the end (the default
      * callback takes chunks for 100 elements or more, all arrays).
      *
      * RPG notes: see NATIVE309; CLEAR = blanks and zeros; DIM(n) =
      * an array of n elements; QUALIFIED = fields named Q.N; LIKEDS(Q)
      * = a structure like Q; EVAL Q2 = Q makes Q2 share the storage of
      * Q (issue #978) until one of them gets new storage (CLEAR).
     DREC              DS
     D  RK                            4
     D  RN                            5  0
     DQ                DS                  QUALIFIED
     D  N                             3  0
     D  S                             4
     DQ2               DS                  LIKEDS(Q)
      * 120 array elements of 1 character: the default callback gives
      * ARR an IndexedStringBuilder of chunks of 1 character
     DARR              DS
     D  AC                            1    DIM(100)
     D  AN                            1  0 DIM(20)
     DLCL              PR             7  0
     DI                S              7  0
     DT                S              7  0
     DR                S             80    VARYING
      * REC cleared at each of 3 iterations: RN is 0 again each time,
      * so T = 1 + 2 + 3; RK keeps the last value.
      * Expected: 6 [k3  ] 3
     C     1             DO        3             I
     C                   CLEAR                   REC
     C                   EVAL      RN = RN + I
     C                   EVAL      RK = 'k' + %CHAR(I)
     C                   EVAL      T = T + RN
     C                   ENDDO
     C                   EVAL      R = %CHAR(T) + ' [' + RK + '] '
     C                   EVAL      R = R + %CHAR(RN)
     C     R             DSPLY
      * Q2 = Q shares the storage of Q; CLEAR Q gives Q new storage,
      * so Q2 keeps 5 and 'qq' when Q.N becomes 7.
      * Expected: 5 [qq  ] 7 [    ]
     C                   EVAL      Q.N = 5
     C                   EVAL      Q.S = 'qq'
     C                   EVAL      Q2 = Q
     C                   CLEAR                   Q
     C                   EVAL      Q.N = 7
     C                   EVAL      R = %CHAR(Q2.N) + ' [' + Q2.S + '] '
     C                   EVAL      R = R + %CHAR(Q.N) + ' [' + Q.S + ']'
     C     R             DSPLY
      * ARR (IndexedStringBuilder) cleared, then written and read.
      * Expected: [ ]y 0 8
     C                   EVAL      AC(1) = 'x'
     C                   EVAL      AN(20) = 9
     C                   CLEAR                   ARR
     C                   EVAL      AC(2) = 'y'
     C                   EVAL      AN(19) = 8
     C                   EVAL      R = '[' + AC(1) + ']' + AC(2) + ' '
     C                   EVAL      R = R + %CHAR(AN(20)) + ' '
     C                   EVAL      R = R + %CHAR(AN(19))
     C     R             DSPLY
      * LCL called 3 times: its local structure is new at each call.
      * Expected: 12 12 12
     C                   EVAL      R = %CHAR(LCL()) + ' ' + %CHAR(LCL())
     C                   EVAL      R = R + ' ' + %CHAR(LCL())
     C     R             DSPLY
      * No SETON LR: the test reads the storage of ARR at the end.
     C                   RETURN
      * LCL: LOC.V starts at its INZ 6, + 1 = 7; CLEAR LOC gives 0;
      * + 5 = 5; returns 7 + 5 = 12 at every call.
     PLCL              B
     DLCL              PI             7  0
     DLOC              DS                  QUALIFIED
     D  V                             5  0 INZ(6)
     D  T                             3
     DW                S              7  0
     C                   EVAL      LOC.V = LOC.V + 1
     C                   EVAL      W = LOC.V
     C                   CLEAR                   LOC
     C                   EVAL      LOC.V = LOC.V + 5
     C                   RETURN    W + LOC.V
     PLCL              E
