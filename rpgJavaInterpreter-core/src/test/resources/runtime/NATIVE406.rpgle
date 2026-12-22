      * NATIVE406: MOVE and MOVEL into whole arrays. Run by
      * NativeRuntimeTest.movesIntoArrays, which expects the same output
      * on both runtimes and no statement left to the old one.
      * A variable or a literal moved into an array is moved into each
      * element; an array moved into an array is moved element by
      * element, up to the shorter of the two. Each element gets what a
      * MOVE (to the right) or MOVEL (to the left) into a single field
      * gives: the digits or characters written over the element, the
      * sign of a negative number with them, (P) blanks or zeros first.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; DIM(n) = array of n elements, A(i) its element i;
      * S in the type column = zoned number; INZ = initial value of each
      * element; DS = data structure, its fields below; VARYING = string
      * of varying length); C = code. MOVE/MOVEL = copy to the right /
      * to the left, (P) = pad the rest; EVAL = assignment; DO = loop
      * with an index; EXSR/BEGSR = call and start of a subroutine;
      * %CHAR = number as text; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DNA               S              5S 0 DIM(3) INZ(12345)
     DNB               S              5S 0 DIM(3) INZ(12345)
     DNC               S              3S 0 DIM(2)
     DSA               S              5    DIM(3) INZ('abcde')
     DSB               S              4    DIM(4) INZ('wxyz')
     DPA               S              7  2 DIM(2) INZ(1)
     DN                S              3  0 INZ(-45)
     DT                S              3    INZ('XY')
     DDS               DS
     D DSF                            2    DIM(3) INZ('..')
     DR                S             80    VARYING
     DI                S              3  0
      * A number, a string and a literal into each element
     C                   MOVE      N             NA
     C                   MOVEL     N             NB
     C                   MOVEL(P)  T             SA
     C                   MOVE      T             SB
     C                   MOVE      123           PA
     C                   EXSR      SHOW
      * Arrays into arrays: shorter into longer, numbers into strings,
      * into an array field of a data structure, longer into shorter,
      * then (P): shorter into longer, padded with zeros
     C                   EVAL      NC(1) = -7
     C                   EVAL      NC(2) = 89
     C                   MOVEL     NC            NA
     C                   MOVE      NC            SB
     C                   MOVEL     SA            DSF
     C                   MOVE(P)   NB            NC
     C                   MOVEL(P)  NC            NB
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * Shows the arrays, one line each (see the test for the values)
     C     SHOW          BEGSR
     C                   EVAL      R = 'NA'
     C     1             DO        3             I
     C                   EVAL      R = R + ' ' + %CHAR(NA(I))
     C                   ENDDO
     C                   EVAL      R = R + ' NB'
     C     1             DO        3             I
     C                   EVAL      R = R + ' ' + %CHAR(NB(I))
     C                   ENDDO
     C                   EVAL      R = R + ' NC'
     C     1             DO        2             I
     C                   EVAL      R = R + ' ' + %CHAR(NC(I))
     C                   ENDDO
     C     R             DSPLY
     C                   EVAL      R = 'SA'
     C     1             DO        3             I
     C                   EVAL      R = R + ' [' + SA(I) + ']'
     C                   ENDDO
     C                   EVAL      R = R + ' SB'
     C     1             DO        4             I
     C                   EVAL      R = R + ' [' + SB(I) + ']'
     C                   ENDDO
     C     R             DSPLY
     C                   EVAL      R = 'PA ' + %CHAR(PA(1)) + ' ' +
     C                             %CHAR(PA(2)) + ' DS [' + DS + ']'
     C     R             DSPLY
     C                   ENDSR
