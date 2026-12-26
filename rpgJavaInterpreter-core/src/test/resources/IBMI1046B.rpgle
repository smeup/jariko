      * IBMI1046B - length of a data structure and *NEXT on its name
      * (jariko #1046). Run by Ibmi1046Test, expected lines taken from IBM i.
      * Fixed format: D lines declare data (DS = data structure), C lines are
      * code, DSPLY prints the line the test checks, SETON LR ends the program.
      * %SIZE is the length in bytes. Each case fills the data structure with
      * dots, writes X into one subfield and prints its position (%SCAN).
      * Expected length / position: R1 7/7 (*NEXT after an overlay with DIM),
      * R2 15/11 and R7 11/11 (*NEXT after a subfield without OVERLAY),
      * R3 7/7, R4 7/7, R5 6/1, R8 11/9 (overlays make the structure longer),
      * R9 11/11 and R10 7/7 (*NEXT after from-to positions and after DIM).
     DR1               DS
     D R1A                            4
     D R1B                            2    OVERLAY(R1) DIM(3)
     D R1C                            1    OVERLAY(R1:*NEXT)
     DR2               DS
     D R2A                           10
     D R2B                            5    OVERLAY(R2:*NEXT)
     DR3               DS
     D R3A                            6    OVERLAY(R3:1)
     D R3B                            1    OVERLAY(R3:*NEXT)
     DR4               DS
     D R4A                            4
     D R4B                            6    OVERLAY(R4)
     D R4C                            1    OVERLAY(R4:*NEXT)
     DR5               DS
     D R5A                            4
     D R5B                            2    OVERLAY(R5:1) DIM(3)
     DR7               DS
     D R7A                           10
     D R7B                            2    OVERLAY(R7:1)
     D R7C                            1    OVERLAY(R7:*NEXT)
     DR8               DS
     D R8A                            4
     D R8B                            3    OVERLAY(R8:9)
     DR9               DS
     D R9A                     1     10
     D R9B                            1    OVERLAY(R9:*NEXT)
     DR10              DS
     D R10A                           2    DIM(3)
     D R10B                           1    OVERLAY(R10:*NEXT)
     DMSG              S             52
     DW                S             60
     C                   EVAL      MSG='R1 size=' + %CHAR(%SIZE(R1))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R1=W
     C                   EVAL      R1C='X'
     C                   EVAL      W=R1
     C                   EVAL      MSG='R1 pos C=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R2 size=' + %CHAR(%SIZE(R2))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R2=W
     C                   EVAL      R2B='X'
     C                   EVAL      W=R2
     C                   EVAL      MSG='R2 pos B=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R3 size=' + %CHAR(%SIZE(R3))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R3=W
     C                   EVAL      R3B='X'
     C                   EVAL      W=R3
     C                   EVAL      MSG='R3 pos B=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R4 size=' + %CHAR(%SIZE(R4))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R4=W
     C                   EVAL      R4C='X'
     C                   EVAL      W=R4
     C                   EVAL      MSG='R4 pos C=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R5 size=' + %CHAR(%SIZE(R5))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R5=W
     C                   EVAL      R5A='X'
     C                   EVAL      W=R5
     C                   EVAL      MSG='R5 pos A=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R7 size=' + %CHAR(%SIZE(R7))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R7=W
     C                   EVAL      R7C='X'
     C                   EVAL      W=R7
     C                   EVAL      MSG='R7 pos C=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R8 size=' + %CHAR(%SIZE(R8))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R8=W
     C                   EVAL      R8B='X'
     C                   EVAL      W=R8
     C                   EVAL      MSG='R8 pos B=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R9 size=' + %CHAR(%SIZE(R9))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R9=W
     C                   EVAL      R9B='X'
     C                   EVAL      W=R9
     C                   EVAL      MSG='R9 pos B=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   EVAL      MSG='R10 size=' + %CHAR(%SIZE(R10))
     C     MSG           DSPLY
     C                   EVAL      W=*ALL'.'
     C                   EVAL      R10=W
     C                   EVAL      R10B='X'
     C                   EVAL      W=R10
     C                   EVAL      MSG='R10 pos B=' + %CHAR(%SCAN('X':W))
     C     MSG           DSPLY
     C                   SETON                                        LR
