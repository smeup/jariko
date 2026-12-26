      * NATC481C: called by NATIVE481 (NativeRuntimeTest.
      * callsWithEveryFormOfParm) with a data structure of 2 occurrences:
      * it puts OCC1 and OCC2 in their first field and adds 100 to the
      * second one.
      * RPG notes: see NATIVE473 and NATIVE481 (OCCURS, OCCUR).
     D PDO             DS                  OCCURS(2)
     D  PDO1                         10
     D  PDO2                          7  0
     C     *ENTRY        PLIST
     C                   PARM                    PDO
     C     1             OCCUR     PDO
     C                   EVAL      PDO1 = 'OCC1'
     C                   EVAL      PDO2 = PDO2 + 100
     C     2             OCCUR     PDO
     C                   EVAL      PDO1 = 'OCC2'
     C                   EVAL      PDO2 = PDO2 + 100
     C                   SETON                                        LR
