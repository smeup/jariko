      * NATIVE288: %CHAR of %DEC (%CHAR(%DEC(value:digits:decimals))),
      * of strings and of numbers, with and without decimals, alone
      * and in a sum, in the main program and in a loop. Run by
      * NativeRuntimeTest.charOfDec, which expects the same output on
      * both runtimes and no statement of the main program left to
      * the old runtime.
      * The old runtime reads the value of %DEC, written as a string,
      * as a Java BigDecimal: with no decimals asked it keeps its
      * integer part, with decimals the BigDecimal itself, with the
      * decimals of the value, whatever the digits and decimals asked
      * for. %CHAR then writes that value as it is (no leading zeros,
      * the sign first).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 9 2 = a number of 9 digits, 2 of them decimal; 10A =
      * a string of 10 characters; 20A = 20 characters; VARYING = a
      * string as long as its value; PR = prototype of a procedure,
      * PI = its interface, VALUE = a parameter passed by value),
      * C = code; P ... B and P ... E = start and end of a procedure.
      * EVAL = assignment; FOR ... ENDFOR = loop; RETURN = the value
      * of the procedure; DSPLY = displayed output; SETON LR = end of
      * program.
     DS                S             10A
     DV                S             10A   VARYING
     DN                S              9  2
     DK                S              5  0
     DI                S              5  0
     DR                S             20A   VARYING
     DFMT              PR            20A   VARYING
     D  X                            10A   VALUE
      * Strings with decimals: the decimals of the string (12.5, 7,
      * -3.14159, .00), the integer part with no decimals (-3)
     C                   EVAL      S = '12.5'
     C                   EVAL      R = %CHAR(%DEC(S:9:2))
     C     R             DSPLY
     C                   EVAL      S = '7'
     C                   EVAL      R = %CHAR(%DEC(S:9:2))
     C     R             DSPLY
     C                   EVAL      V = ' -3.14159'
     C                   EVAL      R = %CHAR(%DEC(V:9:2))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%DEC(V:9:0))
     C     R             DSPLY
     C                   EVAL      S = '0.00'
     C                   EVAL      R = %CHAR(%DEC(S:9:2))
     C     R             DSPLY
      * Numbers: a negative with decimals (-1.50), its integer part
      * (-1), zero (.00), an integer with decimals asked (42)
     C                   EVAL      N = -1.5
     C                   EVAL      R = %CHAR(%DEC(N:9:2))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%DEC(N:9:0))
     C     R             DSPLY
     C                   EVAL      N = 0
     C                   EVAL      R = %CHAR(%DEC(N:9:2))
     C     R             DSPLY
     C                   EVAL      K = 42
     C                   EVAL      R = %CHAR(%DEC(K:9:2))
     C     R             DSPLY
      * In a sum: 12.5 + 1 = 13.5, -1.50 * 2 = -3.00
     C                   EVAL      S = '12.5'
     C                   EVAL      R = %CHAR(%DEC(S:9:2) + 1)
     C     R             DSPLY
     C                   EVAL      N = -1.5
     C                   EVAL      R = %CHAR(%DEC(N:9:2) * 2)
     C     R             DSPLY
      * In a loop, built into a string: 1.25/2.50/3.75/
     C                   EVAL      R = ''
     C                   EVAL      N = 1.25
     C                   FOR       I = 1 TO 3
     C                   EVAL      R = R + %CHAR(%DEC(N * I:9:2)) + '/'
     C                   ENDFOR
     C     R             DSPLY
      * The procedure writes its parameter, which has a local S of its
      * own: -0.5
     C                   EVAL      R = FMT('-.5')
     C     R             DSPLY
     C                   SETON                                        LR
      * FMT: %CHAR of %DEC of its string parameter, through a local S
     PFMT              B
     DFMT              PI            20A   VARYING
     D  X                            10A   VALUE
     DS                S             10A
     C                   EVAL      S = X
     C                   RETURN    %CHAR(%DEC(S:9:2))
     PFMT              E
