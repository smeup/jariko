      * NATIVE409: numbers that got *ZEROS (Z-ADD *ZEROS, INZ(*ZEROS),
      * EVAL = *ZEROS) passed by reference to procedures, by CALLP and
      * in an expression, from the main program and from a procedure.
      * Run by NativeRuntimeTest.zerosPassedByReference: the same output
      * on both runtimes, and no statement left to the old runtime.
      * *ZEROS gives the zero of the type of the variable (issue #884),
      * so a variable the procedure does not change keeps it, and one it
      * changes gets the new value back.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; a parameter without VALUE or
      * CONST is passed by reference: the procedure works on a copy
      * that goes back to the variable at the end of the call;
      * S = standalone variable; INZ = initial value); C = code;
      * P ... B / P ... E = start and end of a procedure. Z-ADD = assign
      * a number (Z-ADD x C 2 0 also declares C, 2 digits, 0 decimals);
      * EVAL = assignment; CALLP = call of a procedure; RETURN = the
      * value of the procedure; %CHAR = number as text; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DSUM              PR
     D P                              2  0
     D Q                              2  0
     D R                              2  0
     DKEEP             PR
     D K                              5  2
     DADD1             PR
     D K                              5  2
     DTWICE            PR             5  2
     D K                              5  2
     DINNER            PR
     DX                S              5  2 INZ(*ZEROS)
     DY                S              5  2
     DV                S              5  2
     DOUT              S             50    VARYING
      * The case of PROCEDURE1: C defined by Z-ADD *ZEROS, given the
      * sum back. Expected: 33
     C                   Z-ADD     11            A                 2 0
     C                   Z-ADD     22            B                 2 0
     C                   Z-ADD     *ZEROS        C                 2 0
     C                   CALLP     SUM(A:B:C)
     C     C             DSPLY
      * X (INZ(*ZEROS)) passed to KEEP, which only reads it: X stays
      * zero; Y = *ZEROS passed to ADD1 gets 1.00 back; then TWICE(Y)
      * in an expression gives 2.00 back to Y and returns 4.00.
      * Expected: X .00 Y 1.00 V 4.00 Y 2.00
     C                   CALLP     KEEP(X)
     C                   EVAL      Y = *ZEROS
     C                   CALLP     ADD1(Y)
     C                   EVAL      OUT = 'X ' + %CHAR(X) + ' Y ' + %CHAR(Y)
     C                   EVAL      V = TWICE(Y)
     C                   EVAL      OUT = OUT + ' V ' + %CHAR(V)
     C                   EVAL      OUT = OUT + ' Y ' + %CHAR(Y)
     C     OUT           DSPLY
      * The same from a procedure, on its locals. Expected:
      * L .00 M 1.00 N 4.00 M 2.00
     C                   CALLP     INNER()
     C                   SETON                                        LR
      * SUM: R = P + Q
     PSUM              B
     DSUM              PI
     D P                              2  0
     D Q                              2  0
     D R                              2  0
     C                   EVAL      R = P + Q
     PSUM              E
      * KEEP: reads K, changes nothing
     PKEEP             B
     DKEEP             PI
     D K                              5  2
     DW                S              5  2
     C                   EVAL      W = K
     PKEEP             E
      * ADD1: K = K + 1
     PADD1             B
     DADD1             PI
     D K                              5  2
     C                   EVAL      K = K + 1
     PADD1             E
      * TWICE: K = K * 2, returns K * 2
     PTWICE            B
     DTWICE            PI             5  2
     D K                              5  2
     C                   EVAL      K = K * 2
     C                   RETURN    K * 2
     PTWICE            E
      * INNER: the cases above on locals L (INZ(*ZEROS)) and M (EVAL
      * M = *ZEROS)
     PINNER            B
     DINNER            PI
     DL                S              5  2 INZ(*ZEROS)
     DM                S              5  2
     DN                S              5  2
     DT                S             50    VARYING
     C                   CALLP     KEEP(L)
     C                   EVAL      M = *ZEROS
     C                   CALLP     ADD1(M)
     C                   EVAL      T = 'L ' + %CHAR(L) + ' M ' + %CHAR(M)
     C                   EVAL      N = TWICE(M)
     C                   EVAL      T = T + ' N ' + %CHAR(N)
     C                   EVAL      T = T + ' M ' + %CHAR(M)
     C     T             DSPLY
     PINNER            E
