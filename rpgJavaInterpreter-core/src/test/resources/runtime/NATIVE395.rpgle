      * NATIVE395: XFOOT, %XFOOT and SORTA of arrays of a procedure:
      * arrays it declares (integer elements and elements with decimals)
      * and an array passed to it by reference, into its locals and into
      * a variable of the program. Run by
      * NativeRuntimeTest.localArrayXFoot,
      * which expects the same output on both runtimes (the old runtime's)
      * and no statement left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals, 10I 0 =
      * integer; DIM(n) = array of n elements; INZ = initial value of
      * each element); C = code. P ... B and P ... E = start and end of a
      * procedure, whose D lines are its own (local) data (PR = its
      * prototype, PI = its interface, a parameter line below them: VALUE
      * = passed by value, none = passed by reference). XFOOT A S = S
      * gets the sum of the elements of A; %XFOOT(A) = that sum in an
      * expression; SORTA A = sorts A (ascending). EVAL = assignment;
      * A(I) = element I of array A; 'A' + B = text A followed by B;
      * %CHAR = number as text; DO n I ... ENDDO = loop with I from 1 to
      * n; RETURN = the value of the
      * procedure; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DR                S             60    VARYING
     DG                S              9  2
     DPA               S              5  0 DIM(3)
     DSUMS             PR            60    VARYING
     DpN                             10I 0 VALUE
     DpA                              5  0 DIM(3)
      * SUMS(3, PA), PA = 10 20 30, then PA as SUMS sorted it.
      * Expected: 6 4.50 60 6 4.50 70 2 9 | 10.50 | 20 30 99
     C                   EVAL      PA(1) = 10
     C                   EVAL      PA(2) = 20
     C                   EVAL      PA(3) = 30
     C                   EVAL      R = SUMS(3 : PA)
     C                   EVAL      R = R + ' | ' + %CHAR(G) + ' | '
     C                   EVAL      R = R + %CHAR(PA(1)) + ' ' + %CHAR(PA(2))
     C                   EVAL      R = R + ' ' + %CHAR(PA(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * SUMS(pN, pA): IA(I) = I, DA(I) = I * 0.75 for I from 1 to pN
      * (INZ 0 before), their sums by XFOOT and %XFOOT, pA summed before
      * and after its first element grows by 10; G of the program gets
      * the sum of IA and DA. Then IA(1) = 9 and pA(1) = 99, both sorted
      * (IA 2 3 9, pA 20 30 99): IA(1) and IA(3) in the result.
     PSUMS             B
     DSUMS             PI            60    VARYING
     DpN                             10I 0 VALUE
     DpA                              5  0 DIM(3)
     DIA               S             10I 0 DIM(3) INZ(0)
     DDA               S              5  2 DIM(3)
     DI                S             10I 0
     DSI               S              9  0
     DSD               S              9  2
     DSA               S              9  0
     DOUT              S             60    VARYING
     C                   DO        pN            I
     C                   EVAL      IA(I) = I
     C                   EVAL      DA(I) = I * 0.75
     C                   ENDDO
     C                   XFOOT     IA            SI
     C                   XFOOT     DA            SD
     C                   XFOOT     pA            SA
     C                   XFOOT     DA            G
     C                   EVAL      G = G + %XFOOT(IA)
     C                   EVAL      pA(1) = pA(1) + 10
     C                   EVAL      OUT = %CHAR(SI) + ' ' + %CHAR(SD) + ' ' +
     C                             %CHAR(SA) + ' ' + %CHAR(%XFOOT(IA)) + ' '
     C                             + %CHAR(%XFOOT(DA)) + ' ' +
     C                             %CHAR(%XFOOT(pA))
     C                   EVAL      IA(1) = 9
     C                   EVAL      pA(1) = 99
     C                   SORTA     IA
     C                   SORTA     pA
     C                   RETURN    OUT + ' ' + %CHAR(IA(1)) + ' ' +
     C                             %CHAR(IA(3))
     PSUMS             E
