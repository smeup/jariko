      * NATC481B: called by NATIVE481 (NativeRuntimeTest.
      * callsWithEveryFormOfParm) with a data structure of 17 bytes, an
      * array of 3 numbers and one of 3 strings, each passed whole: it
      * changes a field of the structure, the last number and string.
      * RPG notes: see NATIVE473. DS = data structure (the indented names
      * are its fields), DIM(3) = array.
     D PDS             DS
     D  PDS1                         10
     D  PDS2                          7  0
     D PN              S              7  0 DIM(3)
     D PS              S             10    DIM(3)
     C     *ENTRY        PLIST
     C                   PARM                    PDS
     C                   PARM                    PN
     C                   PARM                    PS
     C                   EVAL      PDS1 = 'DSCHANGED'
     C                   EVAL      PDS2 = PDS2 + 1
     C                   EVAL      PN(3) = PN(1) + 100
     C                   EVAL      PS(3) = 'LAST'
     C                   SETON                                        LR
