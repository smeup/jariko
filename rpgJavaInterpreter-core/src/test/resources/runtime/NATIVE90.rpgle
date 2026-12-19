      * %ABS (absolute value), natively. The old runtime computes it through a
      * floating point number (a double): an 18-digit value can lose its last
      * digits (123456789012345678 gives 123456789012345680), and the native
      * runtime must lose them the same way. Run by NativeRuntimeTest, with the
      * native runtime off and on: the output must be the same. RPG notes: fixed
      * format, D = declarations (numbers: digits and decimals; R: varying
      * string), C = code. %ABS = absolute value; %CHAR = a number as text; + of
      * strings joins them; EVAL = assignment; IF = condition; DO = counted
      * loop; DSPLY = displayed output (what the test checks); SETON LR = end of
      * program.
     DI                S              9  0 INZ(-7)
     DP                S              7  2 INZ(-2.50)
     DB                S             18  0 INZ(-123456789012345678)
     DQ                S             17  2 INZ(-123456789012345.67)
     DJ                S              9  0
     DT                S              7  2
     DU                S              7  2
     DBB               S             18  0
     DQQ               S             17  2
     DR                S             80    VARYING
      * Twice: the values, %ABS(P) + 1, and Y when %ABS(I) > 5
     C                   DO        2
     C                   EVAL      J = %ABS(I)
     C                   EVAL      T = %ABS(P)
     C                   EVAL      U = %ABS(P) + 1
     C                   EVAL      BB = %ABS(B)
     C                   EVAL      QQ = %ABS(Q)
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(T) + ' ' +
     C                             %CHAR(U) + ' ' + %CHAR(BB) + ' ' +
     C                             %CHAR(QQ)
     C                   IF        %ABS(I) > 5
     C                   EVAL      R = R + ' Y'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
