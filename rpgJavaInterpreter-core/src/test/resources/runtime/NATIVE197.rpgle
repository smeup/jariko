      * NATIVE197: DIV with MVR whose quotient does not fit its target, a
      * number the old runtime holds. P, N and Q are named by a
      * statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.divWithMvrTooLongForTheOldRuntime
      * keeps there), so the native runtime keeps no copy of them. The
      * second pass divides 5000 by 2 into Q, which has 3 digits: the
      * test checks that both runtimes end the same way.
      *
      * RPG notes: see NATIVE168 and NATIVE190.
     DP                S              7  2 INZ(500)
     DN                S              5  0 INZ(2)
     DQ                S              3  0
     DE                S              5  2
     DI                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        2             K
     C     P             DIV       N             Q
     C                   MVR                     E
     C                   EVAL      R = %CHAR(Q) + ' ' + %CHAR(E)
     C     R             DSPLY
     C                   Z-ADD     5000          P
      * Left to the old runtime by the test: it names P, N and Q
     C                   EVAL      I = %SQRT(I*I) + N*0 + Q*0 + P*0
     C                   ENDDO
     C                   SETON                                        LR
