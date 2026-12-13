      * Procedures that the native runtime runs itself, in the frame of
      * the program: parameters passed by value, local variables (with
      * and without INZ), decimal and integer results, a procedure that
      * calls itself, calls in the arguments of other calls and in an IF.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 10I 0 =
      * integer, 7P 2 = packed decimal with 2 decimals; PR = prototype of
      * a procedure, PI = its interface, VALUE = parameter passed by
      * value), C = code, P ... B / P ... E = start and end of a
      * procedure. EVAL = assignment, FOR = loop, RETURN = the value of
      * the procedure, DSPLY = displayed output (what the test checks),
      * SETON LR = end.
     D I               S             10I 0
     D T               S             10I 0
     D D               S              9P 2
     D C               S             10I 0
     D W               S             50
     DSQR              PR            10I 0
     D pN                            10I 0 VALUE
     DFACT             PR            10I 0
     D pN                            10I 0 VALUE
     DADD2             PR            10I 0
     D pA                            10I 0 VALUE
     D pB                            10I 0 VALUE
     DHALF             PR             7P 2
     D pN                             5P 0 VALUE
     DCOUNT            PR            10I 0
     DBLANK            PR            10I 0
      * Sum of the squares of 1..10: 385
     C                   EVAL      T = 0
     C                   FOR       I = 1 TO 10
     C                   EVAL      T = T + SQR(I)
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
      * 10! = 3628800 (FACT calls itself), then 5! + 3! = 126
     C                   EVAL      T = FACT(10)
     C                   EVAL      W = %CHAR(T) + ' ' + %CHAR(FACT(5) + FACT(3))
     C     W             DSPLY
      * Calls in the arguments of a call: SQR(2) + SQR(3) = 13, twice
      * that plus 1 = 27
     C                   EVAL      T = ADD2(SQR(2) : SQR(3))
     C                   EVAL      I = ADD2(T : ADD2(T : 1))
     C                   EVAL      W = %CHAR(T) + ' ' + %CHAR(I)
     C     W             DSPLY
      * Decimal results: HALF(7) = 3.50, summed 4 times: 14.00
     C                   EVAL      D = 0
     C                   FOR       I = 1 TO 4
     C                   EVAL      D = D + HALF(7)
     C                   ENDFOR
     C                   EVAL      W = %CHAR(D) + ' ' + %CHAR(HALF(3))
     C     W             DSPLY
      * A call in an IF: SQR(4) = 16 is greater than 15
     C                   IF        SQR(4) > 15
     C                   EVAL      W = 'GT'
     C                   ELSE
     C                   EVAL      W = 'LE'
     C                   ENDIF
     C     W             DSPLY
      * COUNT adds 1 to C, a variable of the program, and returns it:
      * from 0, three calls give 1 + 2 + 3 = 6, and C is 3
     C                   EVAL      C = 0
     C                   EVAL      T = 0
     C                   FOR       I = 1 TO 3
     C                   EVAL      T = T + COUNT()
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T) + ' ' + %CHAR(C)
     C     W             DSPLY
      * C is read after COUNT changes it in the old runtime too: 4 + 4
     C                   EVAL      T = COUNT() + C
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
      * BLANK gives 4 at every call: its local string is reset each time
     C                   EVAL      T = BLANK() * 10 + BLANK()
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
     C                   SETON                                        LR
      * The square of pN, through a local variable
     PSQR              B
     DSQR              PI            10I 0
     D pN                            10I 0 VALUE
     D R               S             10I 0
     C                   EVAL      R = pN * pN
     C                   RETURN    R
     PSQR              E
      * pN!, computed by calling itself: its locals are kept by each call
     PFACT             B
     DFACT             PI            10I 0
     D pN                            10I 0 VALUE
     D K               S             10I 0 INZ(1)
     C                   IF        pN <= 1
     C                   RETURN    K
     C                   ENDIF
     C                   EVAL      K = pN
     C                   RETURN    K * FACT(pN - 1)
     PFACT             E
      * pA + pB
     PADD2             B
     DADD2             PI            10I 0
     D pA                            10I 0 VALUE
     D pB                            10I 0 VALUE
     C                   RETURN    pA + pB
     PADD2             E
      * pN / 2 with 2 decimals, through a local string and a decimal; the
      * string comparison keeps it on the old runtime
     PHALF             B
     DHALF             PI             7P 2
     D pN                             5P 0 VALUE
     D V               S              7P 2 INZ(0.5)
     D S               S             10    INZ('HALF')
     C                   IF        S = 'HALF'
     C                   EVAL      V = V * pN
     C                   ENDIF
     C                   RETURN    V
     PHALF             E
      * Adds 1 to C, a variable of the program, and returns it
     PCOUNT            B
     DCOUNT            PI            10I 0
     C                   EVAL      C = C + 1
     C                   RETURN    C
     PCOUNT            E
      * 'AB' + 'X': its first blank is at position 4
     PBLANK            B
     DBLANK            PI            10I 0
     D S               S             10    INZ('AB')
     C                   EVAL      S = %TRIM(S) + 'X'
     C                   RETURN    %SCAN(' ' : S)
     PBLANK            E
