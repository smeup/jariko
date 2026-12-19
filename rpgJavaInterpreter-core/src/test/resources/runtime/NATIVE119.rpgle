      * NATIVE119: %PARMS in procedures that run natively in the frame of
      * their caller. Run by NativeRuntimeTest.parmsInProcedures, which
      * expects on both runtimes: 207 3 X, and checks that no statement of
      * the program goes to the old runtime (so the procedures run
      * natively: a call of a procedure that does not would).
      *
      * RPG notes: fixed format; D = declarations (10I 0 = integer; PR =
      * prototype of a procedure, PI = its interface, VALUE = parameter
      * passed by value; S = standalone variable); C = code; P ... B and
      * P ... E = start and end of the procedure. %PARMS = the number of
      * arguments the procedure received. IF ... ENDIF = condition; EVAL =
      * assignment; RETURN = the value of the procedure; %CHAR = number as
      * text; DSPLY = the output the test asserts on; SETON LR = end of
      * program.
      *
      * TWO(a:b) gives %PARMS * 100 + a + b: TWO(3:4) = 207.
      * THREE(a:b:c) gives %PARMS: 3. MARK(n) gives X when %PARMS = 1.
     DR                S             10I 0
     DW                S             30    VARYING
     DTWO              PR            10I 0
     DpA                             10I 0 VALUE
     DpB                             10I 0 VALUE
     DTHREE            PR            10I 0
     DpA                             10I 0 VALUE
     DpB                             10I 0 VALUE
     DpC                             10I 0 VALUE
     DMARK             PR            10I 0
     DpN                             10I 0 VALUE
     C                   EVAL      R = TWO(3:4)
     C                   EVAL      W = %CHAR(R)
     C                   EVAL      R = THREE(1:2:3)
     C                   EVAL      W = W + ' ' + %CHAR(R)
     C                   EVAL      R = MARK(5)
     C                   IF        R = 1
     C                   EVAL      W = W + ' X'
     C                   ENDIF
     C     W             DSPLY
     C                   SETON                                        LR
     PTWO              B
     DTWO              PI            10I 0
     DpA                             10I 0 VALUE
     DpB                             10I 0 VALUE
     C                   RETURN    %PARMS * 100 + pA + pB
     PTWO              E
     PTHREE            B
     DTHREE            PI            10I 0
     DpA                             10I 0 VALUE
     DpB                             10I 0 VALUE
     DpC                             10I 0 VALUE
     C                   RETURN    %PARMS
     PTHREE            E
      * MARK: 1 when it received exactly one argument, 0 otherwise.
     PMARK             B
     DMARK             PI            10I 0
     DpN                             10I 0 VALUE
     C                   IF        %PARMS = 1
     C                   RETURN    1
     C                   ENDIF
     C                   RETURN    0
     PMARK             E
