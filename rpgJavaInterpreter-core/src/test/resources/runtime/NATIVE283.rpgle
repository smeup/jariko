      * NATIVE283: %DEC of numbers with decimals (%DEC(value:digits:
      * decimals)), in the main program, in a loop and in a procedure.
      * Run by NativeRuntimeTest.decOfNumberWithDecimals, which expects
      * the same output on both runtimes and no statement of the main
      * program left to the old runtime.
      * The value gets the digits and decimals asked for, the extra
      * decimals truncated (issue #963, as on IBM i): T4 gets 3.0800.
      * An integer part too long for the digits is an error (status
      * 00103): see NATIVE292.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 7 3 = a number of 7 digits, 3 of them decimal; INZ =
      * initial value; PR = prototype of a procedure, PI = its
      * interface, VALUE = a parameter passed by value), C = code;
      * P ... B and P ... E = start and end of a procedure. EVAL =
      * assignment (cut to the decimals of the target); FOR ... ENDFOR
      * = loop; RETURN = the value of the procedure; DSPLY = displayed
      * output; SETON LR = end of program.
     DN                S              7  0 INZ(-42)
     DQ                S              7  3 INZ(2.5)
     DBIG              S              7  0 INZ(12345)
     DTOT              S              9  2
     DT4               S              9  4
     DI                S              5  0
     DPCT              PR             9  2
     D  V                             7  3 VALUE
      * %DEC of an integer, of a product, with more decimals than
      * asked (truncated) and of an integer that just fits: 42.00-
      * (DSPLY puts the sign last) 7.50 3.0800 12345.00
     C                   EVAL      TOT = %DEC(N:9:2)
     C     TOT           DSPLY
     C                   EVAL      TOT = %DEC(Q * 3:9:2)
     C     TOT           DSPLY
     C                   EVAL      T4 = %DEC(Q * 1.2345:9:2)
     C     T4            DSPLY
     C                   EVAL      TOT = %DEC(BIG:7:2)
     C     TOT           DSPLY
      * Inside an expression (83.00-), into an integer (2) and in a
      * comparison (GT)
     C                   EVAL      TOT = %DEC(N:9:2) * 2 + 1
     C     TOT           DSPLY
     C                   EVAL      I = %DEC(Q:9:2)
     C     I             DSPLY
     C                   IF        %DEC(Q:5:1) > 2
     C     'GT'          DSPLY
     C                   ENDIF
      * A sum in a loop: 2.5 + 5 + 7.5 = 15.00
     C                   EVAL      TOT = 0
     C                   FOR       I = 1 TO 3
     C                   EVAL      TOT = TOT + %DEC(Q * I:9:2)
     C                   ENDFOR
     C     TOT           DSPLY
      * The procedure gives %DEC(V * 10:9:2): 25.00
     C                   EVAL      TOT = PCT(Q)
     C     TOT           DSPLY
     C                   SETON                                        LR
      * PCT: its parameter times 10, through %DEC
     PPCT              B
     DPCT              PI             9  2
     D  V                             7  3 VALUE
     C                   RETURN    %DEC(V * 10:9:2)
     PPCT              E
