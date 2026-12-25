      * Fields of a data structure with several occurrences (OCCURS):
      * OCCUR and EVAL to its fields, which the native runtime runs while
      * the data structure stays in the storage of the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (the expected values are in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, DS =
      * data structure, its fields follow it; the number = length, then
      * the decimals), C = code. OCCURS(n) makes n copies of the data
      * structure: "n OCCUR DS" selects copy n, and the fields read and
      * write that copy. The indicator in columns 73-74 of OCCUR is set
      * on (*IN50 = '1') when n is out of range, instead of an error.
      * %EDITC(X:'Z') = X as text, zeros suppressed. EVAL = assignment,
      * DO / ENDDO = loop with a counter, DSPLY = displayed output (what
      * the test checks), SETON LR = end.
     D X               S              3  0
     D W               S             30
     D DS              DS                  OCCURS(3)
     D  COD                           7  0
     D  AMT                           5  2
     D  DES                          10
      * Fills each copy: COD = 10 * X, AMT = 1.5 * X, DES = X as text
     C     1             DO        3             X
     C     X             OCCUR     DS
     C                   EVAL      COD = X * 10
     C                   EVAL      AMT = X * 1.5
     C                   EVAL      DES = %EDITC(X:'Z')
     C                   ENDDO
      * Reads them back: [10 1.50   1       ], [20 3.00   2       ],
      * [30 4.50   3       ]
     C     1             DO        3             X
     C     X             OCCUR     DS
     C                   EVAL      W = '[' + %CHAR(COD) + ' ' +
     C                             %CHAR(AMT) + ' ' + DES + ']'
     C     W             DSPLY
     C                   ENDDO
      * Copy 5 does not exist: *IN50 becomes '1' (so "ERROR" is shown;
      * the 50 in columns 9-11 runs DSPLY only when *IN50 is on), and the
      * copy stays 3, so COD is 30
     C     5             OCCUR     DS                                   50
     C   50'ERROR'       DSPLY
     C                   EVAL      W = %CHAR(COD)
     C     W             DSPLY
     C                   SETON                                        LR
