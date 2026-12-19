      * %CHAR of strings, of a timestamp and of a number that only the old
      * runtime holds, natively. %CHAR of a string gives its characters as a
      * fixed-length value: joined with +, a varying string keeps its trailing
      * blanks once in %CHAR. N is named by a statement left to the old runtime
      * in the loop (the one with %SQRT, which the test keeps there), so the old
      * runtime holds it. Run by NativeRuntimeTest, with the native runtime off
      * and on: the output must be the same. RPG notes: fixed format, D =
      * declarations (F: fixed-length string; V: varying string; TS: timestamp,
      * Z; N: number; R: varying string), C = code. %CHAR = a value as text;
      * *ISO0 = the timestamp without separators; %SQRT = square root; + of
      * strings joins them; EVAL = assignment; DO = counted loop; DSPLY =
      * displayed output (what the test checks); SETON LR = end of program.
     DF                S              5    INZ('ab')
     DV                S             10    VARYING
     DTS               S               Z   INZ(Z'2024-01-02-03.04.05.000000')
     DN                S              7  2 INZ(2)
     DR                S             80    VARYING
     C                   EVAL      V = 'cd  '
      * Strings: "(ab   )(cd  )(ef)" twice
     C                   DO        2
     C                   EVAL      R = '(' + %CHAR(F) + ')(' + %CHAR(V) +
     C                             ')(' + %CHAR('ef') + ')'
     C     R             DSPLY
     C                   EVAL      R = %CHAR(V) + '|'
     C     R             DSPLY
     C                   ENDDO
      * The timestamp, with and without separators
     C                   EVAL      R = %CHAR(TS) + ' ' + %CHAR(TS : *ISO0)
     C     R             DSPLY
      * N, held by the old runtime: 3.00, 4.00, 5.00
     C                   DO        3
     C                   EVAL      N = %SQRT(N * N) + 1
     C                   EVAL      R = 'N=' + %CHAR(N)
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
