      * NATIVE425: ADD into whole arrays. Run by
      * NativeRuntimeTest.addIntoWholeArrays, which expects the same
      * output on both runtimes and no statement left to the old one.
      * ADD of two arrays adds them element by element, up to the
      * shorter one; ADD of an array and a number adds the number to
      * each element. With factor 1 the sum of factor 1 and factor 2
      * goes into the result: a copy of the factor 2 array with its
      * elements summed, so a result longer than it keeps its last
      * elements. The sum is a copy of the array of the second addend:
      * the old runtime fails when its elements cannot hold the sum (ADD
      * of a 3 0 array into a 5 2 one), so the arrays here have the same
      * type.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; DIM = array of that many elements; INZ = initial value
      * of every element); C = code. ADD X Y = Y becomes Y + X; A ADD B
      * C = C becomes A + B; EVAL = assignment; %CHAR = a number as
      * text; X(i) = element i of array X; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DA1               S              5  2 DIM(3) INZ(1.5)
     DA2               S              5  2 DIM(3) INZ(2)
     DA3               S              5  2 DIM(2) INZ(7)
     DA4               S              5  2 DIM(4) INZ(1)
     DN                S              3  1 INZ(0.5)
     DRES              S             50    VARYING
      * Expected: 11.00 11.00 4.00, then 8.00 8.00 1.50 and 9.00 9.00
     C                   ADD       A1            A2
     C                   ADD       N             A2
     C                   ADD       A3            A2
     C     A4            ADD       A3            A1
     C                   ADD       2             A3
     C                   EVAL      RES = %CHAR(A2(1)) + ' ' + %CHAR(A2(2))
     C                   EVAL      RES = RES + ' ' + %CHAR(A2(3))
     C     RES           DSPLY
     C                   EVAL      RES = %CHAR(A1(1)) + ' ' + %CHAR(A1(2))
     C                   EVAL      RES = RES + ' ' + %CHAR(A1(3))
     C                   EVAL      RES = RES + ' ' + %CHAR(A3(1))
     C                   EVAL      RES = RES + ' ' + %CHAR(A3(2))
     C     RES           DSPLY
     C                   SETON                                        LR
