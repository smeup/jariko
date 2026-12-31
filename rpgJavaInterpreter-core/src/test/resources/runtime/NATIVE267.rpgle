      * NATIVE267: DIV with MVR into a field of a QUALIFIED data structure
      * (DS.FIELD), dividing by zero: NativeRuntimeTest.
      * divisionByZeroIntoQualifiedField expects a Java
      * ArithmeticException natively. The old runtime raises status 00102
      * (jariko issue 1004).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable, 5 0 = a number of 5 digits, none decimal; DS = data
      * structure, QUALIFIED = its fields are named DS.FIELD; LIKEDS(QD)
      * = a second structure with the same fields), C = code. DIV =
      * the result (when factor 1 is empty) divided by factor 2 into
      * the result; MVR right after DIV = the remainder into its result.
      * Z-ADD = factor 2 into the result; DSPLY = displayed output (not
      * reached); SETON LR = end.
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  I                             3  0
     DQL               DS                  LIKEDS(QD)
     DJ                S              5  0
      * J is 0: the division fails
     C                   Z-ADD     0             J
     C                   Z-ADD     10            QD.N
     C                   DIV       J             QD.N
     C                   MVR                     QL.I
     C     QD.N          DSPLY
     C                   SETON                                        LR
