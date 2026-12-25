      * NATIVE338: indicators added to strings. In jariko, 'A' + *IN21
      * adds "1" (indicator on) or "0" (off) to the string; the same
      * for *ON ("1"), *OFF ("0") and an indicator variable (type N).
      * Run by NativeRuntimeTest.indicatorsAddedToStrings, which expects
      * the same output on both runtimes and nothing handed to the old
      * runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 30 = string of 30 characters, VARYING = its length
      * changes with its value, N = indicator variable, 5 0 = number of
      * 5 digits); C = code; *IN21 = indicator 21, *IN(I) = the
      * indicator of number I; SETON / SETOFF = set indicators on / off;
      * DO n = loop n times; EVAL = assignment; '+' between strings
      * = concatenation; %TRIM = without leading and trailing blanks;
      * %CHAR = a number as a string; DSPLY = output; P / PI = a
      * procedure and its parameters, RETURN = its result; SETON LR =
      * end of program.
     D R               S             30
     D V               S             30    VARYING
     D FLAG            S               N
     D I               S              5  0
     D PIND            PR            30    VARYING
     D  N                             5  0 VALUE
      * An indicator on and off at the end of a string.
      * Expected: "A1" then "A0".
     C                   SETON                                        21
     C                   EVAL      R = 'A' + *IN21
     C     R             DSPLY
     C                   SETOFF                                       21
     C                   EVAL      R = 'A' + *IN21
     C     R             DSPLY
      * Several indicators in a row, in a loop that switches them.
      * Expected: "-01-10-01".
     C                   EVAL      V = ''
     C                   DO        3             I
     C                   IF        I = 2
     C                   SETON                                        21
     C                   SETOFF                                       22
     C                   ELSE
     C                   SETOFF                                       21
     C                   SETON                                        22
     C                   ENDIF
     C                   EVAL      V = V + '-' + *IN21 + *IN22
     C                   ENDDO
     C     V             DSPLY
      * *IN(I): the indicator of number I, 21 then 22.
      * Expected: "21:1 22:0".
     C                   SETON                                        21
     C                   SETOFF                                       22
     C                   EVAL      I = 21
     C                   EVAL      R = %CHAR(I) + ':' + *IN(I)
     C                   EVAL      I = 22
     C                   EVAL      R = %TRIM(R) + ' ' + %CHAR(I) + ':' + *IN(I)
     C     R             DSPLY
      * *ON, *OFF and an indicator variable.
      * Expected: "X10(1)" then "(0)".
     C                   EVAL      FLAG = *ON
     C                   EVAL      R = 'X' + *ON + *OFF + '(' + FLAG + ')'
     C     R             DSPLY
     C                   EVAL      FLAG = *OFF
     C                   EVAL      R = '(' + FLAG + ')'
     C     R             DSPLY
      * A varying string keeps its trailing blank before the indicator.
      * Expected: "[AB 1]".
     C                   EVAL      V = 'AB '
     C                   EVAL      V = V + *IN21
     C                   EVAL      R = '[' + V + ']'
     C     R             DSPLY
      * In a procedure: its result ends with indicator 21.
      * Expected: "P5-1".
     C                   EVAL      V = PIND(5)
     C     V             DSPLY
     C                   SETON                                        LR
      * PIND: the number N, then "-" and indicator 21.
     P PIND            B
     D PIND            PI            30    VARYING
     D  N                             5  0 VALUE
     D T               S             30    VARYING
     D K               S              5  0
      * A loop, so that the procedure runs natively: T = "P" + N.
     C                   EVAL      T = 'P'
     C                   DO        1             K
     C                   EVAL      T = T + %CHAR(N)
     C                   ENDDO
     C                   RETURN    T + '-' + *IN21
     P PIND            E
