      * NATIVE320: figurative constants into numeric fields of a data structure
      * (F5, FP, FI), into fields of a QUALIFIED one (Q.N, Q.P), into elements
      * of numeric arrays (A, AP, AI), in a loop with CLEAR of the same numbers
      * (as the performance test MUTE10_07 does), and into numbers of a
      * procedure and of the program from a procedure. The old runtime coerces
      * the constant to the type of the target; the native runtime does the
      * same, with the value computed once for a number it holds. Run by
      * NativeRuntimeTest.figurativeConstantsIntoFieldsAndElements, which
      * expects the same output on both runtimes and checks that no statement
      * of the main program runs on the old runtime.
      *
      * RPG notes: see NATIVE318 and NATIVE319 (types, figurative constants,
      * EVAL, Z-ADD, MOVE, MOVEL). DS = data structure, a record whose fields
      * (the lines under it, with their positions from and to) share its
      * storage; QUALIFIED = its fields are named Q.N; DIM(3) = an array of 3
      * elements, A(2) its second; DO 3 = a loop of 3 passes; CLEAR = zero for
      * a number; PR = prototype of a procedure, P ... B / P ... E its start
      * and end, PI its return type; RETURN = the value it returns.
     DDS1              DS
     D  F5                     1      5S 0
     D  FP                     6      9P 2
     D  FI                    10     13I 0
     DQ                DS                  QUALIFIED
     D  N                             5S 0
     D  P                             9P 3
     DA                S              5S 0 DIM(3)
     DAP               S              7P 2 DIM(3)
     DAI               S             10I 0 DIM(3)
     DJ                S              3  0 INZ(3)
     DK                S              3  0
     DS2               S              5S 0
     DS5               S             15S 5
     DS9               S             21S 7
     DR                S             80    VARYING
     DLCL              PR            80    VARYING
      * EVAL *HIVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647
     C                   EXSR      SET7
     C                   EVAL      F5 = *HIVAL
     C                   EVAL      FP = *HIVAL
     C                   EVAL      FI = *HIVAL
     C                   EVAL      Q.N = *HIVAL
     C                   EVAL      Q.P = *HIVAL
     C                   EVAL      A(2) = *HIVAL
     C                   EVAL      AP(J) = *HIVAL
     C                   EVAL      AI(2) = *HIVAL
     C                   EXSR      SHOW
      * EVAL *LOVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99
      *   -2147483648
     C                   EXSR      SET7
     C                   EVAL      F5 = *LOVAL
     C                   EVAL      FP = *LOVAL
     C                   EVAL      FI = *LOVAL
     C                   EVAL      Q.N = *LOVAL
     C                   EVAL      Q.P = *LOVAL
     C                   EVAL      A(2) = *LOVAL
     C                   EVAL      AP(J) = *LOVAL
     C                   EVAL      AI(2) = *LOVAL
     C                   EXSR      SHOW
      * EVAL *ZEROS into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 0 .000 0 .00 0
     C                   EXSR      SET7
     C                   EVAL      F5 = *ZEROS
     C                   EVAL      FP = *ZEROS
     C                   EVAL      FI = *ZEROS
     C                   EVAL      Q.N = *ZEROS
     C                   EVAL      Q.P = *ZEROS
     C                   EVAL      A(2) = *ZEROS
     C                   EVAL      AP(J) = *ZEROS
     C                   EVAL      AI(2) = *ZEROS
     C                   EXSR      SHOW
      * EVAL *ALL'9' into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999
     C                   EXSR      SET7
     C                   EVAL      F5 = *ALL'9'
     C                   EVAL      FP = *ALL'9'
     C                   EVAL      FI = *ALL'9'
     C                   EVAL      Q.N = *ALL'9'
     C                   EVAL      Q.P = *ALL'9'
     C                   EVAL      A(2) = *ALL'9'
     C                   EVAL      AP(J) = *ALL'9'
     C                   EVAL      AI(2) = *ALL'9'
     C                   EXSR      SHOW
      * Z-ADD *HIVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647
     C                   EXSR      SET7
     C                   Z-ADD     *HIVAL        F5
     C                   Z-ADD     *HIVAL        FP
     C                   Z-ADD     *HIVAL        FI
     C                   Z-ADD     *HIVAL        Q.N
     C                   Z-ADD     *HIVAL        Q.P
     C                   Z-ADD     *HIVAL        A(2)
     C                   Z-ADD     *HIVAL        AP(J)
     C                   Z-ADD     *HIVAL        AI(2)
     C                   EXSR      SHOW
      * Z-ADD *LOVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99
      *   -2147483648
     C                   EXSR      SET7
     C                   Z-ADD     *LOVAL        F5
     C                   Z-ADD     *LOVAL        FP
     C                   Z-ADD     *LOVAL        FI
     C                   Z-ADD     *LOVAL        Q.N
     C                   Z-ADD     *LOVAL        Q.P
     C                   Z-ADD     *LOVAL        A(2)
     C                   Z-ADD     *LOVAL        AP(J)
     C                   Z-ADD     *LOVAL        AI(2)
     C                   EXSR      SHOW
      * Z-ADD *ZEROS into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 0 .000 0 .00 0
     C                   EXSR      SET7
     C                   Z-ADD     *ZEROS        F5
     C                   Z-ADD     *ZEROS        FP
     C                   Z-ADD     *ZEROS        FI
     C                   Z-ADD     *ZEROS        Q.N
     C                   Z-ADD     *ZEROS        Q.P
     C                   Z-ADD     *ZEROS        A(2)
     C                   Z-ADD     *ZEROS        AP(J)
     C                   Z-ADD     *ZEROS        AI(2)
     C                   EXSR      SHOW
      * Z-ADD *ALL'9' into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999
     C                   EXSR      SET7
     C                   Z-ADD     *ALL'9'       F5
     C                   Z-ADD     *ALL'9'       FP
     C                   Z-ADD     *ALL'9'       FI
     C                   Z-ADD     *ALL'9'       Q.N
     C                   Z-ADD     *ALL'9'       Q.P
     C                   Z-ADD     *ALL'9'       A(2)
     C                   Z-ADD     *ALL'9'       AP(J)
     C                   Z-ADD     *ALL'9'       AI(2)
     C                   EXSR      SHOW
      * MOVE *HIVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647
     C                   EXSR      SET7
     C                   MOVE      *HIVAL        F5
     C                   MOVE      *HIVAL        FP
     C                   MOVE      *HIVAL        FI
     C                   MOVE      *HIVAL        Q.N
     C                   MOVE      *HIVAL        Q.P
     C                   MOVE      *HIVAL        A(2)
     C                   MOVE      *HIVAL        AP(J)
     C                   MOVE      *HIVAL        AI(2)
     C                   EXSR      SHOW
      * MOVE *LOVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99
      *   -2147483648
     C                   EXSR      SET7
     C                   MOVE      *LOVAL        F5
     C                   MOVE      *LOVAL        FP
     C                   MOVE      *LOVAL        FI
     C                   MOVE      *LOVAL        Q.N
     C                   MOVE      *LOVAL        Q.P
     C                   MOVE      *LOVAL        A(2)
     C                   MOVE      *LOVAL        AP(J)
     C                   MOVE      *LOVAL        AI(2)
     C                   EXSR      SHOW
      * MOVE *ZEROS into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 0 .000 0 .00 0
     C                   EXSR      SET7
     C                   MOVE      *ZEROS        F5
     C                   MOVE      *ZEROS        FP
     C                   MOVE      *ZEROS        FI
     C                   MOVE      *ZEROS        Q.N
     C                   MOVE      *ZEROS        Q.P
     C                   MOVE      *ZEROS        A(2)
     C                   MOVE      *ZEROS        AP(J)
     C                   MOVE      *ZEROS        AI(2)
     C                   EXSR      SHOW
      * MOVE *ALL'9' into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999
     C                   EXSR      SET7
     C                   MOVE      *ALL'9'       F5
     C                   MOVE      *ALL'9'       FP
     C                   MOVE      *ALL'9'       FI
     C                   MOVE      *ALL'9'       Q.N
     C                   MOVE      *ALL'9'       Q.P
     C                   MOVE      *ALL'9'       A(2)
     C                   MOVE      *ALL'9'       AP(J)
     C                   MOVE      *ALL'9'       AI(2)
     C                   EXSR      SHOW
      * MOVEL *HIVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 2147483647 99999 999999.999 99999 99999.99 2147483647
     C                   EXSR      SET7
     C                   MOVEL     *HIVAL        F5
     C                   MOVEL     *HIVAL        FP
     C                   MOVEL     *HIVAL        FI
     C                   MOVEL     *HIVAL        Q.N
     C                   MOVEL     *HIVAL        Q.P
     C                   MOVEL     *HIVAL        A(2)
     C                   MOVEL     *HIVAL        AP(J)
     C                   MOVEL     *HIVAL        AI(2)
     C                   EXSR      SHOW
      * MOVEL *LOVAL into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * -99999 -99999.99 -2147483648 -99999 -999999.999 -99999 -99999.99
      *   -2147483648
     C                   EXSR      SET7
     C                   MOVEL     *LOVAL        F5
     C                   MOVEL     *LOVAL        FP
     C                   MOVEL     *LOVAL        FI
     C                   MOVEL     *LOVAL        Q.N
     C                   MOVEL     *LOVAL        Q.P
     C                   MOVEL     *LOVAL        A(2)
     C                   MOVEL     *LOVAL        AP(J)
     C                   MOVEL     *LOVAL        AI(2)
     C                   EXSR      SHOW
      * MOVEL *ZEROS into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 0 .00 0 0 .000 0 .00 0
     C                   EXSR      SET7
     C                   MOVEL     *ZEROS        F5
     C                   MOVEL     *ZEROS        FP
     C                   MOVEL     *ZEROS        FI
     C                   MOVEL     *ZEROS        Q.N
     C                   MOVEL     *ZEROS        Q.P
     C                   MOVEL     *ZEROS        A(2)
     C                   MOVEL     *ZEROS        AP(J)
     C                   MOVEL     *ZEROS        AI(2)
     C                   EXSR      SHOW
      * MOVEL *ALL'9' into the fields and the elements (AP(J) is AP(3)).
      * Expected (a line too long goes on, indented):
      * 99999 99999.99 999999999 99999 999999.999 99999 99999.99 999999999
     C                   EXSR      SET7
     C                   MOVEL     *ALL'9'       F5
     C                   MOVEL     *ALL'9'       FP
     C                   MOVEL     *ALL'9'       FI
     C                   MOVEL     *ALL'9'       Q.N
     C                   MOVEL     *ALL'9'       Q.P
     C                   MOVEL     *ALL'9'       A(2)
     C                   MOVEL     *ALL'9'       AP(J)
     C                   MOVEL     *ALL'9'       AI(2)
     C                   EXSR      SHOW
      * The loop of MUTE10_07: numbers cleared, then given figurative
      * constants, 3 times; S2 5 0 gets *ALL'9' (99999), S5 15 5 *LOVAL then 1
      * more, S9 21 7 (more than a long holds) *HIVAL. Then S9 cleared again.
      * Expected (a line too long goes on, indented):
      * 99999 -9999999998.99999 99999999999999.9999999
      * .0000000
     C     1             DO        3             K
     C                   CLEAR                   S2
     C                   CLEAR                   S5
     C                   CLEAR                   S9
     C                   Z-ADD     *ALL'9'       S2
     C                   EVAL      S5 = *LOVAL
     C                   ADD       1             S5
     C                   EVAL      S9 = *HIVAL
     C                   ENDDO
     C                   EVAL      R = %CHAR(S2) + ' ' + %CHAR(S5)
     C                   EVAL      R = R + ' ' + %CHAR(S9)
     C     R             DSPLY
     C                   CLEAR                   S9
     C                   EVAL      R = %CHAR(S9)
     C     R             DSPLY
      * The numbers given 7, displayed, then given figurative constants (S9 by
      * Z-ADD, S2 by MOVE) and displayed again. The test also runs the program
      * with the statements that display S2, S5 and S9 left to the old runtime,
      * which reads them from its symbol table: the constants must reach it
      * too.
      * Expected (a line too long goes on, indented):
      * 7.00000 7.0000000 7
      * 9999999999.99999 12121212121212.1212121 -99999
     C                   EVAL      S5 = 7
     C                   EVAL      S9 = 7
     C                   EVAL      S2 = 7
     C                   EVAL      R = %CHAR(S5) + ' ' + %CHAR(S9)
     C                   EVAL      R = R + ' ' + %CHAR(S2)
     C     R             DSPLY
     C                   EVAL      S5 = *HIVAL
     C                   Z-ADD     *ALL'12'      S9
     C                   MOVE      *LOVAL        S2
     C                   EVAL      R = %CHAR(S5) + ' ' + %CHAR(S9)
     C                   EVAL      R = R + ' ' + %CHAR(S2)
     C     R             DSPLY
      * LCL: figurative constants into its own numbers and into S2 of the
      * program.
      * Expected (a line too long goes on, indented):
      * 99999.99 -2147483648 0 12121212121212.1212121
      * -99999
     C                   EVAL      R = LCL()
     C     R             DSPLY
     C                   EVAL      R = %CHAR(S2)
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOW: the fields and the elements, displayed on one line.
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(F5)
     C                   EVAL      R = R + ' ' + %CHAR(FP)
     C                   EVAL      R = R + ' ' + %CHAR(FI)
     C                   EVAL      R = R + ' ' + %CHAR(Q.N)
     C                   EVAL      R = R + ' ' + %CHAR(Q.P)
     C                   EVAL      R = R + ' ' + %CHAR(A(2))
     C                   EVAL      R = R + ' ' + %CHAR(AP(J))
     C                   EVAL      R = R + ' ' + %CHAR(AI(2))
     C     R             DSPLY
     C                   ENDSR
      * SET7: every field and element gets 7 first.
     C     SET7          BEGSR
     C                   EVAL      F5 = 7
     C                   EVAL      FP = 7
     C                   EVAL      FI = 7
     C                   EVAL      Q.N = 7
     C                   EVAL      Q.P = 7
     C                   EVAL      A(2) = 7
     C                   EVAL      AP(J) = 7
     C                   EVAL      AI(2) = 7
     C                   ENDSR
      * LCL: LZ 7 2 gets *HIVAL by EVAL, LI 10I 0 *LOVAL by Z-ADD, LP 5P 0
      * *ZEROS by MOVE, LB 21 7 *ALL'12' by MOVEL; S2 of the program gets
      * *LOVAL.
     PLCL              B
     DLCL              PI            80    VARYING
     DLZ               S              7S 2
     DLI               S             10I 0
     DLP               S              5P 0 INZ(5)
     DLB               S             21S 7
     DLT               S             80    VARYING
     C                   EVAL      LZ = *HIVAL
     C                   Z-ADD     *LOVAL        LI
     C                   MOVE      *ZEROS        LP
     C                   MOVEL     *ALL'12'      LB
     C                   EVAL      S2 = *LOVAL
     C                   EVAL      LT = %CHAR(LZ) + ' ' + %CHAR(LI)
     C                   EVAL      LT = LT + ' ' + %CHAR(LP) + ' ' + %CHAR(LB)
     C                   RETURN    LT
     PLCL              E
