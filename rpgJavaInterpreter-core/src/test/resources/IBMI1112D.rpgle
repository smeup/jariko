       ctl-opt cursym('£');
      * jariko #1112: *CURSYM takes the symbol of the ctl-opt statement too.
      * Run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1112Test
      * RPG notes: ctl-opt is the free form of the H specification, written
      * from column 8; D lines declare, C lines are code. DSPLY is the output
      * the test asserts on, SETON LR ends the program.
      * F1 gives [    £12.50]
     D R               S             30    VARYING
     D A               S              7P 2
     C                   EVAL      A = 12.5
     C                   EVAL      R = 'F1 [' + %EDITC(A : '1' : *CURSYM) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
