      * NATIVE482: calls whose PARM lines end the program with an error:
      * the native runtime gives the same error, at the same line, with
      * the same events. Run once for each MODE by NativeRuntimeTest.
      * failuresOfCallsWithEveryFormOfParm: 1 the result is an element
      * out of the array, 2 so is factor 2, 3 factor 2 has more digits
      * than the result, 4 factor 2 is not a number, 5 factor 1 is out of
      * the array (after the call), 6 as 1 with an error indicator, which
      * does not catch it, 7 the program called fails, 8 what comes back
      * has more digits than factor 1, 9 a
      * field of a data structure with OCCURS (jariko cannot pass it).
      * RPG notes: see NATIVE473, NATIVE480 and NATIVE481.
     D MODE            S              1  0
     D ARR             S              7  0 DIM(3)
     D N               S              7  0 INZ(49)
     D D1              S              1  0
     D S               S             10    INZ('NOTNUM')
     D I               S              5  0 INZ(4)
     D DSO             DS                  OCCURS(2)
     D  ON                            7  0
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   SELECT
     C                   WHEN      MODE = 1
     C                   CALL      'NATC481A'
     C                   PARM                    ARR(I)
     C                   WHEN      MODE = 2
     C                   CALL      'NATC481A'
     C                   PARM      ARR(I)        N
     C                   WHEN      MODE = 3
     C                   CALL      'NATC481A'
     C                   PARM      N             D1
     C                   WHEN      MODE = 4
     C                   CALL      'NATC481A'
     C                   PARM      S             N
     C                   WHEN      MODE = 5
     C                   CALL      'NATC481A'
     C     ARR(I)        PARM                    N
     C                   WHEN      MODE = 6
     C                   CALL      'NATC481A'                           99
     C                   PARM                    ARR(I)
     C                   WHEN      MODE = 7
     C                   CALL      'NATC479A'
     C     ARR(1)        PARM      N             ARR(2)
     C                   PARM                    S
     C                   WHEN      MODE = 8
     C                   CALL      'NATC481A'
     C     D1            PARM                    N
     C                   WHEN      MODE = 9
     C                   CALL      'NATC481A'
     C                   PARM                    ON
     C                   ENDSL
     C     'NOT HERE'    DSPLY
     C                   SETON                                        LR
