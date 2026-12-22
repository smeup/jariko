      * NATIVE383: EVAL %SUBST(S:start:length) = value, which changes
      * the characters of S from start (counted from 1) for length
      * characters, into strings of the program and of a procedure. The
      * statements and the procedure run natively; the results are those
      * of the old runtime. Run by NativeRuntimeTest.substTargets, which
      * expects the same output on both runtimes and no statement left
      * to the old runtime.
      * The old runtime puts a value longer than length in whole, then
      * cuts S to its length (IBM i would cut the value to length); a
      * shorter value is completed with blanks; without length, S is
      * changed from start to its end.
      *
      * RPG notes: fixed format, D = declarations (S = standalone, DS =
      * data structure, its fields on the lines below it, QUALIFIED = its
      * fields are named DS.FIELD; 10 = 10 characters, 3 0 = a number of
      * 3 digits; VARYING = a string of variable length; INZ = initial
      * value; DIM(3) = array of 3 elements, ARR(2) the 2nd; PR/PI =
      * prototype and interface of a procedure, the lines below them its
      * parameters, VALUE = passed by value), C = code, P ... B and
      * P ... E = start and end of a procedure, RETURN = its value.
      * EVAL = assignment, + joins strings, %CHAR = a number as text,
      * %LEN = current length, DO 3 K = loop with K from 1 to 3, DSPLY =
      * displayed output (what the test checks), SETON LR = end.
     DS10              S             10    INZ('ABCDEFGHIJ')
     DV                S             10    VARYING INZ('HELLO')
     DARR              S              4    DIM(3) INZ('abcd')
     DI                S              3  0 INZ(2)
     DL                S              3  0 INZ(3)
     DK                S              3  0
     DPDS              DS
     D PF                             6    INZ('123456')
     DQDS              DS                  QUALIFIED
     D QF                             5    INZ('vwxyz')
     DOUT              S             80    VARYING
     DPROC             PR            80    VARYING
     D pS                             5    VALUE
      * A fixed string: 2 characters, a shorter value (blanks after
      * it), a longer one (put in whole, S cut), no length.
      * Expected: ABxyEFGHIJ|Q  yEFGHIJ|1234 yEFGH|1234 yEZ  |
     C                   EVAL      %SUBST(S10:3:2) = 'xy'
     C                   EVAL      OUT = S10
     C                   EVAL      %SUBST(S10:1:3) = 'Q'
     C                   EVAL      OUT = OUT + '|' + S10
     C                   EVAL      %SUBST(S10:1:2) = '1234'
     C                   EVAL      OUT = OUT + '|' + S10
     C                   EVAL      %SUBST(S10:8) = 'Z'
     C                   EVAL      OUT = OUT + '|' + S10 + '|'
     C     OUT           DSPLY
      * Start and length computed; a value read from S itself; a
      * varying string, which grows when the value is longer.
      * Expected: bcybcyEZ  |XYippO|6
     C                   EVAL      %SUBST(S10:I+1:L) = 'abc'
     C                   EVAL      %SUBST(S10:1:3) = %SUBST(S10:4:3)
     C                   EVAL      %SUBST(V:2:3) = 'ipp'
     C                   EVAL      %SUBST(V:1:1) = 'XY'
     C                   EVAL      OUT = S10 + '|' + V + '|' + %CHAR(%LEN(V))
     C     OUT           DSPLY
      * A field of a structure, DS.FIELD, array elements (in a loop,
      * the K-th character of ARR(K)).
      * Expected: 1..456|vwxQ |1bcda2 dab3d
     C                   EVAL      %SUBST(PF:2:2) = '..'
     C                   EVAL      %SUBST(QDS.QF:4) = 'Q'
     C                   EVAL      %SUBST(ARR(2):2:2) = '-'
     C                   DO        3             K
     C                   EVAL      %SUBST(ARR(K):K:1) = %CHAR(K)
     C                   ENDDO
     C                   EVAL      OUT = PF + '|' + QDS.QF + '|' + ARR(1)
     C                             + ARR(2) + ARR(3)
     C     OUT           DSPLY
      * PROC twice: its data starts again from INZ at every call.
      * Expected: 1hello56|abcdef|xyzABz|LLhe|Qqqq|bcybcyEZ !
      *           1ab   56|abcdef|xyzABz|LLab|Qqqq|bcybcyEZ !
     C                   EVAL      OUT = PROC('hello')
     C     OUT           DSPLY
     C                   EVAL      OUT = PROC('ab')
     C     OUT           DSPLY
     C                   SETON                                        LR
      * PROC: %SUBST targets in a procedure: a fixed local (pS has
      * 5 characters, more than 3: put in whole), a varying local
      * from its end, an element of a local array, a field of a local
      * structure named alone and DS.FIELD of a local QUALIFIED one, a
      * string of the program (its last character)
     PPROC             B
     DPROC             PI            80    VARYING
     D pS                             5    VALUE
     DT                S              8    INZ('12345678')
     DTV               S             10    VARYING INZ('abc')
     DTA               S              3    DIM(2) INZ('xyz')
     DLD               DS
     D LF                             4    INZ('LLLL')
     DLQ               DS                  QUALIFIED
     D QQ                             4    INZ('qqqq')
     DR                S             80    VARYING
     C                   EVAL      %SUBST(T:2:3) = pS
     C                   EVAL      %SUBST(TV:4) = 'def'
     C                   EVAL      %SUBST(TA(2):1:2) = 'AB'
     C                   EVAL      %SUBST(LF:3:2) = %SUBST(pS:1:2)
     C                   EVAL      %SUBST(LQ.QQ:1:1) = 'Q'
     C                   EVAL      %SUBST(S10:10:1) = '!'
     C                   EVAL      R = T + '|' + TV + '|' + TA(1) + TA(2)
     C                             + '|' + LF + '|' + LQ.QQ + '|' + S10
     C                   RETURN    R
     PPROC             E
