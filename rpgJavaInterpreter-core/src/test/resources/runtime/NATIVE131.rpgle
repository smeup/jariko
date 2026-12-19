      * NATIVE131: XFOOT, %XFOOT and SORTA in procedures that run natively,
      * on arrays of the program, in loops. Run by
      * NativeRuntimeTest.xfootAndSortaInProcedures, which expects the
      * same output on both runtimes (expected values in the comments)
      * and checks that no statement of the program goes to the old
      * runtime (so the procedures run natively: a call of a procedure
      * that does not would).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals, 7 2 = 7
      * digits with 2 decimals, 10I 0 = integer, 3 = 3 characters;
      * DIM(n) = array of n elements; VARYING = string of varying length;
      * PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value); C = code; P ... B and P ... E = start
      * and end of a procedure, whose D lines are its own (local) data.
      * XFOOT A R = R gets the sum of the elements of A (cut to the
      * decimals of R); %XFOOT(A) = that sum in an expression; SORTA A =
      * sorts A in ascending order. DO n K ... ENDDO = loop with K from 1
      * to n; EVAL = assignment; CALLP = call of a procedure; RETURN = the
      * value of the procedure; %CHAR = number as text; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DARR              S              5  0 DIM(5)
     DDEC              S              7  2 DIM(3)
     DNAM              S              3    DIM(4)
     DTOT              S              9  0
     DX                S              7  1
     DK                S             10I 0
     DR                S             50    VARYING
     DSUMS             PR            10I 0
     DpN                             10I 0 VALUE
     DTENTHS           PR             7  1
     DSORTALL          PR
     DpN                             10I 0 VALUE
      * 1. SUMS(3) fills ARR in a loop and sums it each time (see below);
      * TOT is set by XFOOT in the procedure. Expected: 200 60
     C                   EVAL      K = SUMS(3)
     C                   EVAL      R = %CHAR(K) + ' ' + %CHAR(TOT)
     C     R             DSPLY
      * 2. TENTHS sums DEC (1.25 + 2.50 - 0.06 = 3.69) into a local with
      * one decimal: the second decimal is cut. Expected: 3.6
     C                   EVAL      DEC(1) = 1.25
     C                   EVAL      DEC(2) = 2.50
     C                   EVAL      DEC(3) = -0.06
     C                   EVAL      X = TENTHS()
     C                   EVAL      R = %CHAR(X)
     C     R             DSPLY
      * 3. SORTALL(5) sets ARR in a loop to 23 16 9 2 -5, then sorts it
      * and NAM. Expected: -5,2,9,16,23, and ANT,CAT,DOG,EMU,
     C                   EVAL      NAM(1) = 'DOG'
     C                   EVAL      NAM(2) = 'CAT'
     C                   EVAL      NAM(3) = 'EMU'
     C                   EVAL      NAM(4) = 'ANT'
     C                   CALLP     SORTALL(5)
     C                   EVAL      R = ''
     C                   DO        5             K
     C                   EVAL      R = R + %CHAR(ARR(K)) + ','
     C                   ENDDO
     C     R             DSPLY
     C                   EVAL      R = ''
     C                   DO        4             K
     C                   EVAL      R = R + NAM(K) + ','
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
      * SUMS(n): for I from 1 to n, ARR(I) = I * 10, then the local L gets
      * the sum of ARR by XFOOT and SUMV adds L and %XFOOT(ARR):
      * 2 * (10 + 30 + 60) = 200. At the end XFOOT puts the sum of ARR
      * (60) into TOT, a variable of the program.
     PSUMS             B
     DSUMS             PI            10I 0
     DpN                             10I 0 VALUE
     DI                S             10I 0
     DL                S              9  0
     DSUMV             S             10I 0
     C                   DO        pN            I
     C                   EVAL      ARR(I) = I * 10
     C                   XFOOT     ARR           L
     C                   EVAL      SUMV = SUMV + L + %XFOOT(ARR)
     C                   ENDDO
     C                   XFOOT     ARR           TOT
     C                   RETURN    SUMV
     PSUMS             E
      * TENTHS: the sum of DEC into a local of 7 digits, 1 decimal.
     PTENTHS           B
     DTENTHS           PI             7  1
     DLD               S              7  1
     C                   XFOOT     DEC           LD
     C                   RETURN    LD
     PTENTHS           E
      * SORTALL(n): ARR(I) = 30 - I * 7 for I from 1 to n, then ARR and
      * NAM sorted.
     PSORTALL          B
     DSORTALL          PI
     DpN                             10I 0 VALUE
     DI                S             10I 0
     C                   DO        pN            I
     C                   EVAL      ARR(I) = 30 - I * 7
     C                   ENDDO
     C                   SORTA     ARR
     C                   SORTA     NAM
     PSORTALL          E
