      * NATIVE421: CLEAR of array elements and of variables only the old
      * runtime holds, Z-ADD, ADD and SUB into array elements, Z-ADD
      * into whole arrays and into a variable the Z-ADD itself defines.
      * Run by NativeRuntimeTest.clearAndZAddOfElementsArraysAndOldData,
      * which keeps the statements with KEPT on the old runtime and
      * expects the same output on both runtimes and only those
      * statements left to the old one. The KEPT statements, in a loop,
      * (KEPTS = S1 and the like) name S1, V1, N1 and Y: the native
      * runtime then leaves these variables in the symbol table of the
      * old runtime (copying them at every pass would cost more), and
      * its CLEAR and Z-ADD assign them there, as the old runtime does.
      * CLEAR gives blanks to a string, zero to a number, length 0 to a
      * varying string (an element of a varying array too) and
      * 0001-01-01-00.00.00.000000 to a timestamp. Z-ADD and ADD cut the
      * integer digits that do not fit the target (123456.789 into a 5 2
      * element is 456.78). Z-ADD into a whole array gives every element
      * the value.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; DIM = array; DS = data structure, its fields below it;
      * VARYING = variable-length string; Z = timestamp; INZ = initial
      * value); C = code. EVAL = assignment; CLEAR = reset to blanks or
      * zeros; Z-ADD = assignment of a number; ADD/SUB without factor 1
      * = add to/subtract from the result field; a length in the result
      * field columns (Y 5 0) defines that variable; TIME = the current
      * timestamp; DO n ... ENDDO = loop n times; %CHAR = as a string;
      * %LEN = the length; DSPLY = the output the test asserts on; SETON
      * LR = end of program.
     DA3               S              3    DIM(3)
     DV3               S              5    VARYING DIM(2)
     DN3               S              5  2 DIM(3)
     DDS1              DS
     D FA                             2  0 DIM(3)
     DTS               S               Z
     DS1               S             10    INZ('abc')
     DV1               S             10    VARYING INZ('abc')
     DN1               S              5  0 INZ(7)
     DI                S              3  0 INZ(2)
     DKEPTS            S             10
     DKEPTV            S             10    VARYING
     DKEPTN            S              5  0
     DKEPTI            S              1  0 INZ(1)
     DR                S             60    VARYING
      * CLEAR of elements. Expected: [aaa   ccc] 2 0 1.50 .00 [3 0 5]
     C                   EVAL      A3(1) = 'aaa'
     C                   EVAL      A3(2) = 'bbb'
     C                   EVAL      A3(3) = 'ccc'
     C                   CLEAR                   A3(I)
     C                   EVAL      R = '[' + A3(1) + A3(2) + A3(3) + ']'
     C                   EVAL      V3(1) = 'xy'
     C                   EVAL      V3(2) = 'zw'
     C                   CLEAR                   V3(I)
     C                   EVAL      N3(1) = 1.5
     C                   EVAL      N3(2) = 2.25
     C                   CLEAR                   N3(I)
     C                   EVAL      FA(1) = 3
     C                   EVAL      FA(2) = 4
     C                   EVAL      FA(3) = 5
     C                   CLEAR                   FA(I)
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(V3(1))) + ' '
     C                   EVAL      R = R + %CHAR(%LEN(V3(2))) + ' '
     C                   EVAL      R = R + %CHAR(N3(1)) + ' ' + %CHAR(N3(2))
     C                   EVAL      R = R + ' [' + %CHAR(FA(1)) + ' '
     C                   EVAL      R = R + %CHAR(FA(2)) + ' '
     C                   EVAL      R = R + %CHAR(FA(3)) + ']'
     C     R             DSPLY
      * Z-ADD, ADD and SUB into elements. Expected: 13.50 456.78 -2 7
     C                   Z-ADD     12            N3(1)
     C                   Z-ADD     123456.789    N3(2)
     C                   ADD       1.5           N3(1)
     C                   SUB       2             FA(I)
     C                   Z-ADD     N1            FA(3)
     C                   EVAL      R = %CHAR(N3(1)) + ' ' + %CHAR(N3(2)) + ' '
     C                   EVAL      R = R + %CHAR(FA(2)) + ' ' + %CHAR(FA(3))
     C     R             DSPLY
      * Z-ADD into whole arrays. Expected: 3.00 3.00 9 9
     C                   Z-ADD     3             N3
     C                   Z-ADD     9             FA
     C                   EVAL      R = %CHAR(N3(1)) + ' ' + %CHAR(N3(3)) + ' '
     C                   EVAL      R = R + %CHAR(FA(1)) + ' ' + %CHAR(FA(3))
     C     R             DSPLY
      * Y defined by Z-ADD, then the loop of KEPT statements, which
      * leaves S1, V1, N1 and Y to the old runtime. Expected: 3
     C                   Z-ADD     1             Y                 5 0
     C                   DO        2
     C                   EVAL      KEPTS = S1
     C                   EVAL      KEPTV = V1
     C                   EVAL      KEPTN = N1
     C                   EVAL      Y = Y + KEPTI
     C                   ENDDO
     C     Y             DSPLY
      * CLEAR and Z-ADD of them, CLEAR of a timestamp. Expected:
      * [          ] 0 0, 41, then 0001-01-01-00.00.00.000000
     C                   CLEAR                   S1
     C                   CLEAR                   V1
     C                   CLEAR                   N1
     C                   Z-ADD     41            Y
     C                   EVAL      R = '[' + S1 + '] ' + %CHAR(%LEN(V1))
     C                   EVAL      R = R + ' ' + %CHAR(N1)
     C     R             DSPLY
     C     Y             DSPLY
     C                   TIME                    TS
     C                   CLEAR                   TS
     C     TS            DSPLY
     C                   SETON                                        LR
