      * NATIVE132: a procedure that declares an array with the name of an
      * array of the program: its statements use its own array, which
      * hides the one of the program, on both runtimes. Run by
      * NativeRuntimeTest.localArrayHidesProgramArray, which expects the
      * same output on both runtimes: 134 18 6.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals, 10I 0 =
      * integer; DIM(n) = array of n elements; VARYING = string of varying
      * length; PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value); C = code; P ... B and P ... E = start
      * and end of a procedure, whose D lines are its own (local) data.
      * XFOOT A R = R gets the sum of the elements of A; %XFOOT(A) = that
      * sum in an expression; SORTA A = sorts A. DO n K ... ENDDO = loop
      * with K from 1 to n; EVAL = assignment; RETURN = the value of the
      * procedure; %CHAR = number as text; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DARR              S              5  0 DIM(3)
     DK                S             10I 0
     DR                S             50    VARYING
     DLOC              PR            10I 0
     DpN                             10I 0 VALUE
     DELEM             PR            10I 0
     DpN                             10I 0 VALUE
      * ARR of the program is 1 2 3. LOC(3) fills its own ARR with 2 4 6:
      * XFOOT gives 12, %XFOOT after SORTA 12 again, its first element 2:
      * 12 + 12 * 10 + 2 = 134. ELEM(3) only writes and reads elements of
      * its own ARR: 3 + 6 + 9 = 18. ARR of the program stays 1 2 3 (sum
      * 6). Expected: 134 18 6
     C                   EVAL      ARR(1) = 1
     C                   EVAL      ARR(2) = 2
     C                   EVAL      ARR(3) = 3
     C                   EVAL      R = %CHAR(LOC(3))
     C                   EVAL      K = ELEM(3)
     C                   EVAL      R = R + ' ' + %CHAR(K)
     C                   EVAL      R = R + ' ' + %CHAR(%XFOOT(ARR))
     C     R             DSPLY
     C                   SETON                                        LR
      * LOC(n): its ARR(I) = I * 2 for I from 1 to n, summed and sorted.
     PLOC              B
     DLOC              PI            10I 0
     DpN                             10I 0 VALUE
     DARR              S              5  0 DIM(3)
     DI                S             10I 0
     DS1               S             10I 0
     C                   DO        pN            I
     C                   EVAL      ARR(I) = I * 2
     C                   ENDDO
     C                   XFOOT     ARR           S1
     C                   SORTA     ARR
     C                   RETURN    S1 + %XFOOT(ARR) * 10 + ARR(1)
     PLOC              E
      * ELEM(n): its ARR(I) = I * 3 for I from 1 to n, then their sum.
     PELEM             B
     DELEM             PI            10I 0
     DpN                             10I 0 VALUE
     DARR              S              5  0 DIM(3)
     DI                S             10I 0
     DS1               S             10I 0
     C                   DO        pN            I
     C                   EVAL      ARR(I) = I * 3
     C                   ENDDO
     C                   DO        pN            I
     C                   EVAL      S1 = S1 + ARR(I)
     C                   ENDDO
     C                   RETURN    S1
     PELEM             E
