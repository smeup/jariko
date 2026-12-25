      * NATIVE160: EVAL with += of whole arrays of the program in a
      * procedure that runs natively, in a loop: an array, %SUBARR of one
      * and an array field of a data structure. Run by
      * NativeRuntimeTest.arrayPlusAssignInProcedures, which expects the
      * same output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE159 (EVAL A += B = each element of A plus the
      * element of B at its position, %SUBARR(A:s:n) = the n elements of
      * A from element s) and NATIVE151 (PR/PI and P ... B/E = a
      * procedure, its D lines are its local data, VALUE = parameter
      * passed by value, RETURN = its value; DO n K ... ENDDO = loop with
      * K from 1 to n). %CHAR = number as text; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DNA               S              5  0 DIM(3)
     DNB               S              3  0 DIM(3)
     DNC               S              3  2 DIM(3)
     DDS1              DS
     D QTY                            5  2 DIM(3)
     DJ                S              3  0
     DR                S             60    VARYING
     DGROW             PR            60    VARYING
     DpN                             10I 0 VALUE
     C                   DO        3             J
     C                   EVAL      NB(J) = J
     C                   EVAL      NC(J) = J * 0.25
     C                   ENDDO
      * Twice: the arrays keep their values from one call to the next.
      * Expected: GROWN:3,7,11|.75,1.50,2.25 then
      * GROWN:6,14,22|1.50,3.00,4.50
     C                   DO        2             J
     C                   EVAL      R = GROW(3)
     C                   EVAL      R = R + %CHAR(NA(1)) + ',' + %CHAR(NA(2))
     C                             + ',' + %CHAR(NA(3)) + '|' + %CHAR(QTY(1))
     C                             + ',' + %CHAR(QTY(2)) + ',' + %CHAR(QTY(3))
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
      * GROW(n): n times NA += NB (1, 2, 3 each time) and QTY += NC
      * (0.25, 0.50, 0.75 each time), then elements 2 and 3 of NA plus
      * the first 2 elements of NB; it returns 'GROWN:' (the main program
      * shows the arrays: in a procedure, NA(1) on the right of an EVAL
      * would be read as a call of a procedure NA)
     PGROW             B
     DGROW             PI            60    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DOUT              S             60    VARYING
     C                   DO        pN            K
     C                   EVAL      NA += NB
     C                   EVAL      QTY += NC
     C                   ENDDO
     C                   EVAL      %SUBARR(NA:2) += NB
     C                   EVAL      OUT = 'GROWN:'
     C                   RETURN    OUT
     PGROW             E
