      * NATIVE141: RESET of the locals of a procedure, in a loop, and TIME
      * into locals of a procedure and into a variable of the program, all
      * in procedures that run natively. Run by
      * NativeRuntimeTest.resetAndTimeInProcedures, which expects the same
      * output on both runtimes (values in the comments) and no statement
      * left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals, 10I 0 =
      * integer; INZ = initial value; VARYING = string of varying length;
      * PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value); C = code; P ... B and P ... E = start
      * and end of a procedure, whose D lines are its own (local) data.
      * RESET X = X back to its initial value (INZ, or blanks and zeros);
      * Z-ADD 5 W with a length in columns 64-68 defines W, which RESET
      * sets to 0. TIME T = the current time into T: HHMMSS for 6 digits,
      * HHMMSSDDMMYY for 12, HHMMSSDDMMYYYY for 14. DO n K ... ENDDO =
      * loop with K from 1 to n; EVAL = assignment, + of strings joins
      * them; %CHAR = number as text; %REM = remainder; IF ... ENDIF =
      * condition; RETURN = the value of the procedure; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DR                S             60    VARYING
     DG14              S             14  0
     DRST              PR            60    VARYING
     DpN                             10I 0 VALUE
     DTIM              PR             2
      * RST(3) changes its locals, resets them and adds them up, three
      * times. Expected: 7 ABC[XY]0 /7 ABC[XY]0 /7 ABC[XY]0 / 27 (both
      * runtimes drop the trailing blank of a value assigned to a VARYING)
     C                   EVAL      R = RST(3)
     C     R             DSPLY
      * TIM checks its locals of 6, 12 and 14 digits; G14 of the program
      * gets the time and year of now. Expected: OK OK
     C                   EVAL      R = TIM()
     C                   IF        %REM(G14 : 10000) >= 2026
     C                   EVAL      R = R + ' OK'
     C                   ELSE
     C                   EVAL      R = R + ' KO ' + %CHAR(G14)
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
      * RST(n): n times, its locals CNT, NAM, VAR and W changed, then
      * reset and shown; the sum of the changed CNT is 8 + 9 + 10 = 27.
     PRST              B
     DRST              PI            60    VARYING
     DpN                             10I 0 VALUE
     DCNT              S              5  0 INZ(7)
     DNAM              S              4    INZ('ABC')
     DVAR              S             10    VARYING INZ('XY')
     DI                S             10I 0
     DSUM              S             10I 0
     DOUT              S             60    VARYING
     C                   DO        pN            I
     C                   EVAL      CNT = CNT + I
     C                   EVAL      NAM = 'ZZZZ'
     C                   EVAL      VAR = 'CHANGED'
     C                   Z-ADD     5             W                 3 0
     C                   EVAL      SUM = SUM + CNT
     C                   RESET                   CNT
     C                   RESET                   NAM
     C                   RESET                   VAR
     C                   RESET                   W
     C                   EVAL      SUM = SUM + W
     C                   EVAL      OUT = OUT + %CHAR(CNT) + ' ' + NAM
     C                   EVAL      OUT = OUT + '[' + VAR + '] '
     C                   EVAL      OUT = OUT + %CHAR(W) + ' /'
     C                   ENDDO
     C                   RETURN    OUT + ' ' + %CHAR(SUM)
     PRST              E
      * TIM: TIME into T6, T12 and T14 (locals) and into G14 (of the
      * program); 'OK' when the hours, minutes and seconds of T6 are
      * valid, T12 ends with the year in 2 digits and T14 with the year in
      * 4 digits (2026 or later).
     PTIM              B
     DTIM              PI             2
     DT6               S              6  0
     DT12              S             12  0
     DT14              S             14  0
     C                   TIME                    T6
     C                   TIME                    T12
     C                   TIME                    T14
     C                   TIME                    G14
     C                   IF        T6 <= 235959 AND
     C                             %REM(T12 : 100) >= 26 AND
     C                             %REM(T14 : 10000) >= 2026 AND
     C                             %REM(T14 : 100) = %REM(T12 : 100)
     C                   RETURN    'OK'
     C                   ENDIF
     C                   RETURN    'KO'
     PTIM              E
