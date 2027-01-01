     H CURSYM('£')
      * jariko #1112: *CURSYM in a subprocedure takes the symbol of the H
      * specification. Run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1112Test
      * RPG notes: fixed format; the H line sets options of the program, D
      * lines declare, C lines are code, the P lines open and close a
      * subprocedure. DSPLY is the output the test asserts on, SETON LR ends
      * the program.
      * P1 gives [ £1,234.50]
     D EDIT            PR            20    VARYING
     D R               S             60    VARYING
     D A               S              7P 2
     C                   EVAL      A = -1234.5
     C                   EVAL      R = 'P1 [' + EDIT() + ']'
     C     R             DSPLY
     C                   SETON                                        LR
     P EDIT            B
     D EDIT            PI            20    VARYING
     D B               S              7P 2
     C                   EVAL      B = 1234.5
     C                   RETURN    %EDITC(B : '1' : *CURSYM)
     P EDIT            E
