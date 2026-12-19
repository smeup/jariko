      * NATIVE285: %DEC of strings (%DEC(string:digits:decimals)),
      * fixed and varying, with and without decimals, in the main
      * program, in a loop and in a procedure. Run by
      * NativeRuntimeTest.decOfStringWithDecimals, which expects the
      * same output on both runtimes and no statement of the main
      * program left to the old runtime.
      * The old runtime reads the string, without its leading and
      * trailing blanks and with ',' read as '.', as a Java BigDecimal:
      * with decimals it keeps its value with the decimals of the
      * string, whatever the digits and decimals asked for; the EVAL
      * then cuts it to the decimals of the target.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 9 2 = a number of 9 digits, 2 of them decimal; 10A =
      * a string of 10 characters; VARYING = a string as long as its
      * value; INZ = initial value; PR = prototype of a procedure, PI =
      * its interface, VALUE = a parameter passed by value), C = code;
      * P ... B and P ... E = start and end of a procedure. EVAL =
      * assignment; FOR ... ENDFOR = loop; IF ... ENDIF = condition;
      * RETURN = the value of the procedure; DSPLY = displayed output
      * (a negative number shows its sign last); SETON LR = end of
      * program.
     DS                S             10A
     DV                S             10A   VARYING
     DTOT              S              9  2
     DT4               S              9  4
     DI                S              5  0
     DAMT              PR             9  2
     D  X                            10A   VALUE
      * The decimals asked for (12.50), fewer (7.00), more, cut by
      * the EVAL (3.14), a sign (1.50-), a comma (2.25), a plus sign
      * (8.00) and more decimals kept by a target of 4 (3.1415)
     C                   EVAL      S = '  12.50'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '7'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '3.14159'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '-1.5'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '2,25'
     C                   EVAL      TOT = %DEC(S:9:2)
     C     TOT           DSPLY
     C                   EVAL      S = '+8'
     C                   EVAL      TOT = %DEC(S:5:1)
     C     TOT           DSPLY
     C                   EVAL      S = '3.14159'
     C                   EVAL      T4 = %DEC(S:9:2)
     C     T4            DSPLY
      * A varying string, with decimals (40.75) and without (40),
      * inside an expression (82.50) and in a comparison (GT)
     C                   EVAL      V = ' 40.75 '
     C                   EVAL      TOT = %DEC(V:9:2)
     C     TOT           DSPLY
     C                   EVAL      I = %DEC(V:5:0)
     C     I             DSPLY
     C                   EVAL      TOT = %DEC(V:9:2) * 2 + 1
     C     TOT           DSPLY
     C                   IF        %DEC(V:9:2) > 40.5
     C     'GT'          DSPLY
     C                   ENDIF
      * A sum in a loop: 1.25 + 1.25 + 1.25 = 3.75
     C                   EVAL      S = '1.25'
     C                   EVAL      TOT = 0
     C                   FOR       I = 1 TO 3
     C                   EVAL      TOT = TOT + %DEC(S:9:2)
     C                   ENDFOR
     C     TOT           DSPLY
      * The procedure gives %DEC of its parameter: 99.90
     C                   EVAL      TOT = AMT('99.9')
     C     TOT           DSPLY
     C                   SETON                                        LR
      * AMT: its string parameter as a number with 2 decimals
     PAMT              B
     DAMT              PI             9  2
     D  X                            10A   VALUE
     C                   RETURN    %DEC(X:9:2)
     PAMT              E
