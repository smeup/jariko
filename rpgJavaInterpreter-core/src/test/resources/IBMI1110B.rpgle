      * jariko #1110: an indicator compared with a data structure, and
      * %LOOKUP of a character in an array of indicators. Every line run on
      * IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1110Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
      * D1-D4: the columns are = <> < <= > >=, Y when true, of IND and a
      * data structure: *ON and '1' (equal), *OFF and '1' (less), D3 DS '0'
      * and *ON (less), D4 *ON and '1 ' (equal).
      * K1-K4: IA is 0100; %LOOKUP of '1' is 2, of '0' 1, of ' ' and 'A' 0.
     D MSG             S             52    VARYING
     D R               S              6
     D IND             S              1N
     D C1              S              1
     D N               S              3P 0
     D IA              S              1N   DIM(4)
     D DS1             DS
     D  F1                            1
     D DS2             DS
     D  F2                            2
     C                   EVAL      IND = *ON
     C                   EVAL      F1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = DS1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> DS1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < DS1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= DS1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > DS1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= DS1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'D1 [' + R + ']'
     C     MSG           DSPLY
     C                   EVAL      IND = *OFF
     C                   EVAL      F1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = DS1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> DS1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < DS1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= DS1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > DS1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= DS1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'D2 [' + R + ']'
     C     MSG           DSPLY
     C                   EVAL      IND = *ON
     C                   EVAL      F1 = '0'
     C                   EVAL      R = *BLANKS
     C                   IF        DS1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        DS1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        DS1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        DS1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        DS1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        DS1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'D3 [' + R + ']'
     C     MSG           DSPLY
     C                   EVAL      IND = *ON
     C                   EVAL      F2 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = DS2
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> DS2
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < DS2
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= DS2
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > DS2
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= DS2
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'D4 [' + R + ']'
     C     MSG           DSPLY
     C                   EVAL      IA = *OFF
     C                   EVAL      IA(2) = *ON
     C                   EVAL      C1 = '1'
     C                   EVAL      N = %LOOKUP(C1 : IA)
     C                   EVAL      MSG = 'K1 [' + %CHAR(N) + ']'
     C     MSG           DSPLY
     C                   EVAL      IA = *OFF
     C                   EVAL      IA(2) = *ON
     C                   EVAL      C1 = '0'
     C                   EVAL      N = %LOOKUP(C1 : IA)
     C                   EVAL      MSG = 'K2 [' + %CHAR(N) + ']'
     C     MSG           DSPLY
     C                   EVAL      IA = *OFF
     C                   EVAL      IA(2) = *ON
     C                   EVAL      C1 = ' '
     C                   EVAL      N = %LOOKUP(C1 : IA)
     C                   EVAL      MSG = 'K3 [' + %CHAR(N) + ']'
     C     MSG           DSPLY
     C                   EVAL      IA = *OFF
     C                   EVAL      IA(2) = *ON
     C                   EVAL      C1 = 'A'
     C                   EVAL      N = %LOOKUP(C1 : IA)
     C                   EVAL      MSG = 'K4 [' + %CHAR(N) + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
