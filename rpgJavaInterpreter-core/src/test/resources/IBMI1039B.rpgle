      * IBMI1039B: *BLANKS, *HIVAL and *LOVAL assigned to a structure with
      * OCCURS (more copies, OCCUR picks the current one) write the current
      * copy only. Run by Ibmi1039Test; the expected lines are the output on
      * IBM i V7R5 (docs/ibmi-proof/IBMI1039B.rpgle).
      * 
      * RPG notes: fixed format; D = declarations; C = code. EVAL =
      * assignment, MOVE/MOVEL = copy; CA = the subfield of the current copy;
      * DSPLY = the output; SETON LR = end of program.
      * 
      * Each block sets ppp into copy 1 and qqq into copy 2, assigns the
      * constant with copy 1 current, shows it (-cur) and copy 2 (-2), then
      * assigns it with copy 2 current and shows copy 1 (-1). Tags: BL, HI,
      * LO = the constant; E, R, L = EVAL, MOVE, MOVEL.
     DDSC              DS                  OCCURS(2)
     D CA                             3
     DR                S             40    VARYING
      * The blocks: 3 constants by 3 operations.
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   EVAL      DSC = *BLANKS
     C                   EVAL      R = 'BLE-cur [' + CA + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'BLE-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      DSC = *BLANKS
     C     1             OCCUR     DSC
     C                   EVAL      R = 'BLE-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVE      *BLANKS       DSC
     C                   EVAL      R = 'BLR-cur [' + CA + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'BLR-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVE      *BLANKS       DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'BLR-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVEL     *BLANKS       DSC
     C                   EVAL      R = 'BLL-cur [' + CA + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'BLL-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVEL     *BLANKS       DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'BLL-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   EVAL      DSC = *HIVAL
     C                   EVAL      R = 'HIE-cur N'
     C                   IF        CA = *HIVAL
     C                   EVAL      R = 'HIE-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'HIE-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      DSC = *HIVAL
     C     1             OCCUR     DSC
     C                   EVAL      R = 'HIE-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVE      *HIVAL        DSC
     C                   EVAL      R = 'HIR-cur N'
     C                   IF        CA = *HIVAL
     C                   EVAL      R = 'HIR-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'HIR-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVE      *HIVAL        DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'HIR-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVEL     *HIVAL        DSC
     C                   EVAL      R = 'HIL-cur N'
     C                   IF        CA = *HIVAL
     C                   EVAL      R = 'HIL-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'HIL-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVEL     *HIVAL        DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'HIL-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   EVAL      DSC = *LOVAL
     C                   EVAL      R = 'LOE-cur N'
     C                   IF        CA = *LOVAL
     C                   EVAL      R = 'LOE-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'LOE-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      DSC = *LOVAL
     C     1             OCCUR     DSC
     C                   EVAL      R = 'LOE-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVE      *LOVAL        DSC
     C                   EVAL      R = 'LOR-cur N'
     C                   IF        CA = *LOVAL
     C                   EVAL      R = 'LOR-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'LOR-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVE      *LOVAL        DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'LOR-1 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   MOVEL     *LOVAL        DSC
     C                   EVAL      R = 'LOL-cur N'
     C                   IF        CA = *LOVAL
     C                   EVAL      R = 'LOL-cur Y'
     C                   ENDIF
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'LOL-2 [' + CA + ']'
     C     R             DSPLY
     C     1             OCCUR     DSC
     C                   EVAL      CA = 'ppp'
     C     2             OCCUR     DSC
     C                   MOVEL     *LOVAL        DSC
     C     1             OCCUR     DSC
     C                   EVAL      R = 'LOL-1 [' + CA + ']'
     C     R             DSPLY
     C                   SETON                                        LR
