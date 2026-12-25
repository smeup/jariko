      * NATIVE249: statements whose value calls a procedure and reads
      * an array element out of the array, or divides by zero, before
      * or after the call. Run by NativeRuntimeTest.
      * failuresBeforeCallsInValues, which expects the same output on
      * both runtimes. The old runtime evaluates a value from left to
      * right: what fails before a call stops the statement before the
      * call is made, so N (the calls of CNT and CTS) does not change.
      * The native runtime makes the calls before the statement, so
      * such statements are left to the old runtime. MONITOR catches
      * each error and shows N.
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements; 7 2 =
      * a number of 7 digits, 2 of them decimals; 10A VARYING = a
      * string of at most 10 characters), C = code; EVAL = assignment;
      * IF/ENDIF, DOW/ENDDO = if and while; MONITOR ... ON-ERROR ...
      * ENDMON = try ... catch; DSPLY = displayed output; SETON LR = end
      * of program. P ... B and P ... E = start and end of a procedure
      * (PR = its prototype, PI = its interface, VALUE = a parameter
      * passed by value, RETURN = its value).
     DPA               S              7  2 DIM(3) INZ(2)
     DSA               S             10A   DIM(3) INZ('AB')
     DI                S              5  0 INZ(4)
     DX                S              7  2
     DZ                S              5  0 INZ(0)
     DS                S             20A   VARYING
     DN                S              5  0
     DCNT              PR             7  2
     DpV                              7  2 VALUE
     DCTS              PR            10A   VARYING
     DpS                             10A   VARYING VALUE
     DDIVR             PR             7  2
     DpZ                              5  0 VALUE
      * Into a numeric variable, element first: N stays 0
     C                   MONITOR
     C                   EVAL      X = PA(I) + CNT(1)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Into a numeric element, element first: N stays 0
     C                   MONITOR
     C                   EVAL      PA(1) = PA(I) * CNT(1)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Into a numeric variable, division first: N stays 0
     C                   MONITOR
     C                   EVAL      X = 1 / Z + CNT(1)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Into a string variable, element first: N stays 0
     C                   MONITOR
     C                   EVAL      S = SA(I) + CTS('X')
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Condition of an IF, element first: N stays 0
     C                   MONITOR
     C                   IF        PA(I) > CNT(1)
     C                   DSPLY                   X
     C                   ENDIF
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Condition of a DOW, element first: N stays 0
     C                   MONITOR
     C                   DOW       PA(I) > CNT(1)
     C                   EVAL      X = X + 1
     C                   ENDDO
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * RETURN of DIVR divides before its call of CNT: N stays 0 (DIVR
      * has a MONITOR, so it runs on the old runtime)
     C                   EVAL      X = DIVR(Z)
     C     N             DSPLY
      * The element in the argument of the call: read just before the
      * call in both runtimes, N stays 0
     C                   MONITOR
     C                   EVAL      X = PA(1) + CNT(PA(I))
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * The element after the call: CNT is called, N = 1
     C                   MONITOR
     C                   EVAL      X = CNT(1) + PA(I)
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
      * Nothing fails: X = 2 + 3 (1 plus N = 2), N = 2
     C                   EVAL      X = PA(1) + CNT(1)
     C                   DSPLY                   X
     C     N             DSPLY
     C                   SETON                                        LR
      * CNT: counts the call, returns pV plus the count
     PCNT              B
     DCNT              PI             7  2
     DpV                              7  2 VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pV + N
     PCNT              E
      * CTS: counts the call, returns pS
     PCTS              B
     DCTS              PI            10A   VARYING
     DpS                             10A   VARYING VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pS
     PCTS              E
      * DIVR: divides 1 by pZ, then calls CNT; -1 when it fails (the
      * MONITOR of the caller does not catch an error of a procedure)
     PDIVR             B
     DDIVR             PI             7  2
     DpZ                              5  0 VALUE
     C                   MONITOR
     C                   RETURN    1 / pZ + CNT(1)
     C                   ON-ERROR
     C                   RETURN    -1
     C                   ENDMON
     PDIVR             E
