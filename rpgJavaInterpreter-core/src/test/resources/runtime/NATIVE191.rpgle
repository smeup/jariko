      * NATIVE191: DIV by zero into a number the old runtime holds. D and
      * Z are named by a statement left to the old runtime in the loop
      * (the one with %SQRT, which
      * NativeRuntimeTest.divByZeroIntoANumberTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them. The second
      * pass divides D by Z, which is then 0: the test checks the error of
      * the native runtime, a Java ArithmeticException. The old runtime
      * raises status 00102 (jariko issue 1004).
      *
      * RPG notes: see NATIVE168 and NATIVE190.
     DD                S              7  2 INZ(100)
     DZ                S              5  0 INZ(2)
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
     C                   DIV       Z             D
     C                   EVAL      R = %CHAR(D)
     C     R             DSPLY
      * Left to the old runtime by the test: it names D and Z (Z becomes 0)
     C                   EVAL      Z = %SQRT(D * 0) + Z * 0
     C                   ENDDO
     C                   SETON                                        LR
