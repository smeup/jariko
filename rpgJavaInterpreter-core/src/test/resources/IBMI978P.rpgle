      * jariko #978: called by IBMI978C with a shorter data structure
     D R               S             20
     D PDS             DS
     D  P1                            5
     D  P2                            5
     D LOC             DS                  LIKEDS(PDS)
     C     *ENTRY        PLIST
     C                   PARM                    PDS
     C                   EVAL      LOC.P1 = '11111'
     C                   EVAL      LOC.P2 = '22222'
     C                   EVAL      PDS = LOC
     C                   EVAL      R = 'P0 [' + P1 + ']'
     C     R             DSPLY
     C                   SETON                                        LR
