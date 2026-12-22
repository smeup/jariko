      * NATIVE362: procedures with a value whose RETURN statements are not
      * (only) their last line, run by NativeRuntimeTest.returnNotLast,
      * which expects the same output on both runtimes and checks which
      * statements run on the old runtime. A RETURN ends the procedure
      * where it is: inside IF, SELECT, nested loops or a subroutine. The
      * native runtime runs such a procedure when it cannot end without a
      * RETURN with a value (its last line is a RETURN, or an IF with an
      * ELSE or a SELECT with an OTHER whose blocks all end with one); the
      * old runtime gives no value at all when the procedure ends without
      * one, so PNOELSE (IF without ELSE as its last line) stays there.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, 0 decimals; a length alone = a string of that
      * length; N = indicator, *ON/*OFF); C = code. P ... B and P ... E =
      * start and end of a procedure (PR = its prototype, PI = its
      * interface, the parameter lines below them, VALUE = by value; the
      * length on the PR/PI line = the type of the value it returns).
      * EVAL = assignment; RETURN = end of the procedure, with its value;
      * IF/ELSEIF/ELSE/ENDIF; SELECT/WHEN/OTHER/ENDSL = switch; DO n ...
      * ENDDO = loop n times; DOW cond ... ENDDO = while loop; EXSR = call
      * of a subroutine (BEGSR ... ENDSR, inside the procedure); 51 in
      * columns 10-11 of a line = run it only when indicator 51 is on (N51
      * = when off); SETON/SETOFF = indicators on/off; %CHAR = number as
      * text; DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DN                S              5  0
     DR                S            100    VARYING
     DS                S             10
     DB                S               N
     DPSIGN            PR             5  0
     DpN                              5  0 VALUE
     DPSEL             PR             5  0
     DpN                              5  0 VALUE
     DPLOOP            PR             5  0
     DpN                              5  0 VALUE
     DPFACT            PR             9  0
     DpN                              5  0 VALUE
     DPNAME            PR            10
     DpN                              5  0 VALUE
     DPPOS             PR              N
     DpN                              5  0 VALUE
     DPCOND            PR             5  0
     DpN                              5  0 VALUE
     DPNOELSE          PR             5  0
     DpN                              5  0 VALUE
      * PSIGN of 7, -3, 0 (RETURN in IF, ELSEIF and ELSE): 1 -1 0
     C                   EVAL      R = %CHAR(PSIGN(7)) + ' '
     C                   EVAL      R = R + %CHAR(PSIGN(-3)) + ' '
     C                   EVAL      R = R + %CHAR(PSIGN(0))
     C     R             DSPLY
      * PSEL of 1 (RETURN in a WHEN: 10), 2 (RETURN in a subroutine called
      * from a WHEN: 20), 3 (RETURN in OTHER: 300): 10 20 300
     C                   EVAL      R = %CHAR(PSEL(1)) + ' '
     C                   EVAL      R = R + %CHAR(PSEL(2)) + ' '
     C                   EVAL      R = R + %CHAR(PSEL(3))
     C     R             DSPLY
      * PLOOP of 6 (RETURN from inside two loops at I = 2, J = 3: 23),
      * of 100 (never: the RETURN after the loops, -1): 23 -1
     C                   EVAL      R = %CHAR(PLOOP(6)) + ' '
     C                   EVAL      R = R + %CHAR(PLOOP(100))
     C     R             DSPLY
      * PFACT of 5 (recursion, RETURN 1 in an IF for 1): 120
     C                   EVAL      N = PFACT(5)
     C     N             DSPLY
      * PNAME of 1 and 2 (strings returned from IF and ELSE): |ONE|MANY|
     C                   EVAL      R = '|' + %TRIM(PNAME(1)) + '|'
     C                   EVAL      R = R + %TRIM(PNAME(2)) + '|'
     C     R             DSPLY
      * PPOS of 4 (assigned to B) and -4 (tested by IF): indicators
      * returned from IF and ELSE, P for *ON and N for *OFF: PN
     C                   EVAL      R = 'N'
     C                   EVAL      B = PPOS(4)
     C                   IF        B
     C                   EVAL      R = 'P'
     C                   ENDIF
     C                   IF        PPOS(-4)
     C                   EVAL      R = R + 'P'
     C                   ELSE
     C                   EVAL      R = R + 'N'
     C                   ENDIF
     C     R             DSPLY
      * PCOND of 1 (indicator 51 on: the conditioned RETURN, 5) and 2 (off:
      * the last RETURN, 7): 5 7
     C                   EVAL      R = %CHAR(PCOND(1)) + ' '
     C                   EVAL      R = R + %CHAR(PCOND(2))
     C     R             DSPLY
      * PNOELSE of 3 (RETURN in its IF: 30), on the old runtime: 30
     C                   EVAL      N = PNOELSE(3)
     C     N             DSPLY
     C                   SETON                                        LR
      * PSIGN: 1, -1 or 0, returned from the blocks of its last IF
     PPSIGN            B
     DPSIGN            PI             5  0
     DpN                              5  0 VALUE
     C                   IF        pN > 0
     C                   RETURN    1
     C                   ELSEIF    pN < 0
     C                   RETURN    -1
     C                   ELSE
     C                   RETURN    0
     C                   ENDIF
     PPSIGN            E
      * PSEL: 10 for 1; for 2 the subroutine SUB20 returns 20 (the RETURN
      * 99 after it is never run); pN * 100 otherwise
     PPSEL             B
     DPSEL             PI             5  0
     DpN                              5  0 VALUE
     C                   SELECT
     C                   WHEN      pN = 1
     C                   RETURN    10
     C                   WHEN      pN = 2
     C                   EXSR      SUB20
     C                   RETURN    99
     C                   OTHER
     C                   RETURN    pN * 100
     C                   ENDSL
      * SUB20: RETURN with a value from inside a subroutine
     C     SUB20         BEGSR
     C                   RETURN    20
     C                   ENDSR
     PPSEL             E
      * PLOOP: I * 10 + J for the first I (1 to 3) and J (1 to 3) with
      * I * J >= pN, from inside both loops; -1 after them
     PPLOOP            B
     DPLOOP            PI             5  0
     DpN                              5  0 VALUE
     DI                S              5  0
     DJ                S              5  0
     C                   EVAL      I = 0
     C                   DOW       I < 3
     C                   EVAL      I = I + 1
     C                   EVAL      J = 0
     C                   DO        3
     C                   EVAL      J = J + 1
     C                   IF        I * J >= pN
     C                   RETURN    I * 10 + J
     C                   ENDIF
     C                   ENDDO
     C                   ENDDO
     C                   RETURN    -1
     PPLOOP            E
      * PFACT: pN!, 1 returned early for pN <= 1
     PPFACT            B
     DPFACT            PI             9  0
     DpN                              5  0 VALUE
     C                   IF        pN <= 1
     C                   RETURN    1
     C                   ENDIF
     C                   RETURN    pN * PFACT(pN - 1)
     PPFACT            E
      * PNAME: 'ONE' for 1, 'MANY' otherwise
     PPNAME            B
     DPNAME            PI            10
     DpN                              5  0 VALUE
     C                   IF        pN = 1
     C                   RETURN    'ONE'
     C                   ELSE
     C                   RETURN    'MANY'
     C                   ENDIF
     PPNAME            E
      * PPOS: *ON for a positive pN, *OFF otherwise
     PPPOS             B
     DPPOS             PI              N
     DpN                              5  0 VALUE
     C                   IF        pN > 0
     C                   RETURN    *ON
     C                   ELSE
     C                   RETURN    *OFF
     C                   ENDIF
     PPPOS             E
      * PCOND: 5 when indicator 51 is on (pN = 1), 7 otherwise
     PPCOND            B
     DPCOND            PI             5  0
     DpN                              5  0 VALUE
     C                   SETOFF                                       51
     C                   IF        pN = 1
     C                   SETON                                        51
     C                   ENDIF
     C   51              RETURN    5
     C                   RETURN    7
     PPCOND            E
      * PNOELSE: pN * 10 for a positive pN; no RETURN reached otherwise
     PPNOELSE          B
     DPNOELSE          PI             5  0
     DpN                              5  0 VALUE
     C                   IF        pN > 0
     C                   RETURN    pN * 10
     C                   ENDIF
     PPNOELSE          E
