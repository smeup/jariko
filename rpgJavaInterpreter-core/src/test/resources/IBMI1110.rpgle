      * jariko #1110: an indicator compared with a character value. Every
      * line run on IBM i (V7R5, CCSID 280). With IF the six columns are
      * = <> < <= > >=, Y when true. With COMP they are the indicators
      * 50 (higher), 51 (lower) and 52 (equal).
      * Run by: evaluation/Ibmi1110Test
      * RPG notes: fixed format; D lines declare, C lines are code. COMP
      * compares its two operands and sets the indicators in columns 71-76.
      * DSPLY is the output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D R               S              6
     D IND             S              1N
     D IND2            S              1N
     D C1              S              1
     D C2              S              2
     D V               S              3    VARYING
      * L1: IND ? C1, IND = *ON, C1 = '1': [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L1 [' + R + ']'
     C     MSG           DSPLY
      * R1: C1 ? IND, IND = *ON, C1 = '1': [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R1 [' + R + ']'
     C     MSG           DSPLY
      * L2: IND ? C1, IND = *ON, C1 = '0': [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '0'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L2 [' + R + ']'
     C     MSG           DSPLY
      * R2: C1 ? IND, IND = *ON, C1 = '0': [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '0'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R2 [' + R + ']'
     C     MSG           DSPLY
      * L3: IND ? C1, IND = *OFF, C1 = '1': [ YYY  ]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L3 [' + R + ']'
     C     MSG           DSPLY
      * R3: C1 ? IND, IND = *OFF, C1 = '1': [ Y  YY]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R3 [' + R + ']'
     C     MSG           DSPLY
      * L4: IND ? C1, IND = *OFF, C1 = '0': [Y  Y Y]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = '0'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L4 [' + R + ']'
     C     MSG           DSPLY
      * R4: C1 ? IND, IND = *OFF, C1 = '0': [Y  Y Y]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = '0'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R4 [' + R + ']'
     C     MSG           DSPLY
      * L5: IND ? C1, IND = *ON, C1 = ' ': [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = ' '
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L5 [' + R + ']'
     C     MSG           DSPLY
      * R5: C1 ? IND, IND = *ON, C1 = ' ': [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = ' '
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R5 [' + R + ']'
     C     MSG           DSPLY
      * L6: IND ? C1, IND = *OFF, C1 = ' ': [ Y  YY]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = ' '
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L6 [' + R + ']'
     C     MSG           DSPLY
      * R6: C1 ? IND, IND = *OFF, C1 = ' ': [ YYY  ]
     C                   EVAL      IND = *OFF
     C                   EVAL      C1 = ' '
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R6 [' + R + ']'
     C     MSG           DSPLY
      * L7: IND ? C1, IND = *ON, C1 = '2': [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '2'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L7 [' + R + ']'
     C     MSG           DSPLY
      * R7: C1 ? IND, IND = *ON, C1 = '2': [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = '2'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R7 [' + R + ']'
     C     MSG           DSPLY
      * L8: IND ? C1, IND = *ON, C1 = 'A': [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = 'A'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C1
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C1
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C1
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C1
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C1
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C1
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'L8 [' + R + ']'
     C     MSG           DSPLY
      * R8: C1 ? IND, IND = *ON, C1 = 'A': [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      C1 = 'A'
     C                   EVAL      R = *BLANKS
     C                   IF        C1 = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        C1 >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'R8 [' + R + ']'
     C     MSG           DSPLY
      * T1: IND ? C2, IND = *ON, C2 = '1': [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      C2 = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C2
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C2
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C2
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C2
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C2
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C2
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'T1 [' + R + ']'
     C     MSG           DSPLY
      * T2: IND ? C2, IND = *ON, C2 = '11': [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      C2 = '11'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = C2
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> C2
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < C2
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= C2
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > C2
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= C2
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'T2 [' + R + ']'
     C     MSG           DSPLY
      * V1: IND ? V, IND = *ON, V = '': [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      V = ''
     C                   EVAL      R = *BLANKS
     C                   IF        IND = V
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> V
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < V
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= V
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > V
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= V
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'V1 [' + R + ']'
     C     MSG           DSPLY
      * V2: IND ? V, IND = *ON, V = '1': [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      V = '1'
     C                   EVAL      R = *BLANKS
     C                   IF        IND = V
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> V
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < V
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= V
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > V
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= V
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'V2 [' + R + ']'
     C     MSG           DSPLY
      * N1: IND ? '1', IND = *ON: [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      R = *BLANKS
     C                   IF        IND = '1'
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> '1'
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < '1'
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= '1'
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > '1'
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= '1'
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'N1 [' + R + ']'
     C     MSG           DSPLY
      * I1: IND ? IND2, IND = *ON, IND2 = *OFF: [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      IND2 = *OFF
     C                   EVAL      R = *BLANKS
     C                   IF        IND = IND2
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> IND2
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < IND2
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= IND2
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > IND2
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= IND2
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'I1 [' + R + ']'
     C     MSG           DSPLY
      * Z1: IND ? *ZERO, IND = *ON: [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      R = *BLANKS
     C                   IF        IND = *ZERO
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> *ZERO
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < *ZERO
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= *ZERO
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > *ZERO
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= *ZERO
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'Z1 [' + R + ']'
     C     MSG           DSPLY
      * Z2: IND ? *ZERO, IND = *OFF: [Y  Y Y]
     C                   EVAL      IND = *OFF
     C                   EVAL      R = *BLANKS
     C                   IF        IND = *ZERO
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> *ZERO
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < *ZERO
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= *ZERO
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > *ZERO
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= *ZERO
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'Z2 [' + R + ']'
     C     MSG           DSPLY
      * Z3: *ZERO ? IND, IND = *ON: [ YYY  ]
     C                   EVAL      IND = *ON
     C                   EVAL      R = *BLANKS
     C                   IF        *ZERO = IND
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        *ZERO <> IND
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        *ZERO < IND
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        *ZERO <= IND
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        *ZERO > IND
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        *ZERO >= IND
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'Z3 [' + R + ']'
     C     MSG           DSPLY
      * B1: IND ? *BLANKS, IND = *ON: [ Y  YY]
     C                   EVAL      IND = *ON
     C                   EVAL      R = *BLANKS
     C                   IF        IND = *BLANKS
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> *BLANKS
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < *BLANKS
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= *BLANKS
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > *BLANKS
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= *BLANKS
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'B1 [' + R + ']'
     C     MSG           DSPLY
      * B2: IND ? *OFF, IND = *OFF: [Y  Y Y]
     C                   EVAL      IND = *OFF
     C                   EVAL      R = *BLANKS
     C                   IF        IND = *OFF
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> *OFF
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < *OFF
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= *OFF
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > *OFF
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= *OFF
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'B2 [' + R + ']'
     C     MSG           DSPLY
      * B3: IND ? *ON, IND = *ON: [Y  Y Y]
     C                   EVAL      IND = *ON
     C                   EVAL      R = *BLANKS
     C                   IF        IND = *ON
     C                   EVAL      %SUBST(R:1:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <> *ON
     C                   EVAL      %SUBST(R:2:1) = 'Y'
     C                   ENDIF
     C                   IF        IND < *ON
     C                   EVAL      %SUBST(R:3:1) = 'Y'
     C                   ENDIF
     C                   IF        IND <= *ON
     C                   EVAL      %SUBST(R:4:1) = 'Y'
     C                   ENDIF
     C                   IF        IND > *ON
     C                   EVAL      %SUBST(R:5:1) = 'Y'
     C                   ENDIF
     C                   IF        IND >= *ON
     C                   EVAL      %SUBST(R:6:1) = 'Y'
     C                   ENDIF
     C                   EVAL      MSG = 'B3 [' + R + ']'
     C     MSG           DSPLY
      * P1: *IN41 COMP *ZERO, *IN41 = *ON: [100]
     C                   EVAL      *IN41 = *ON
     C                   SETOFF                                       505152
     C     *IN41         COMP      *ZERO                              505152
     C                   EVAL      MSG = 'P1 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P2: *IN41 COMP *ZERO, *IN41 = *OFF: [001]
     C                   EVAL      *IN41 = *OFF
     C                   SETOFF                                       505152
     C     *IN41         COMP      *ZERO                              505152
     C                   EVAL      MSG = 'P2 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P3: *ZERO COMP *IN41, *IN41 = *ON: [010]
     C                   EVAL      *IN41 = *ON
     C                   SETOFF                                       505152
     C     *ZERO         COMP      *IN41                              505152
     C                   EVAL      MSG = 'P3 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P4: *IN41 COMP C1, *IN41 = *ON, C1 = '0': [100]
     C                   EVAL      *IN41 = *ON
     C                   EVAL      C1 = '0'
     C                   SETOFF                                       505152
     C     *IN41         COMP      C1                                 505152
     C                   EVAL      MSG = 'P4 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P5: *IN41 COMP C1, *IN41 = *OFF, C1 = '1': [010]
     C                   EVAL      *IN41 = *OFF
     C                   EVAL      C1 = '1'
     C                   SETOFF                                       505152
     C     *IN41         COMP      C1                                 505152
     C                   EVAL      MSG = 'P5 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P6: *IN41 COMP *BLANKS, *IN41 = *ON: [100]
     C                   EVAL      *IN41 = *ON
     C                   SETOFF                                       505152
     C     *IN41         COMP      *BLANKS                            505152
     C                   EVAL      MSG = 'P6 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P7: *IN41 COMP *ON, *IN41 = *ON: [001]
     C                   EVAL      *IN41 = *ON
     C                   SETOFF                                       505152
     C     *IN41         COMP      *ON                                505152
     C                   EVAL      MSG = 'P7 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P8: *IN41 COMP '0', *IN41 = *OFF: [001]
     C                   EVAL      *IN41 = *OFF
     C                   SETOFF                                       505152
     C     *IN41         COMP      '0'                                505152
     C                   EVAL      MSG = 'P8 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
      * P9: C1 COMP *IN41, *IN41 = *ON, C1 = '0': [010]
     C                   EVAL      *IN41 = *ON
     C                   EVAL      C1 = '0'
     C                   SETOFF                                       505152
     C     C1            COMP      *IN41                              505152
     C                   EVAL      MSG = 'P9 [' + *IN50 + *IN51 + *IN52 + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
