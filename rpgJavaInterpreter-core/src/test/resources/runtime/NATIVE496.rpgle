      * NATIVE496: what SORTA and EVAL of a whole array DS.FIELD do when
      * they fail, or are at the limit, one case for each value of MODE,
      * a parameter. Run on both runtimes by runtime/NativeRuntimeTest
      * (failuresOfWholeArraysOfQualifiedStructures), which asserts that
      * they fail in the same way.
      * RPG notes: see NATIVE495. MONITOR ... ON-ERROR ... ENDMON = try,
      * catch, end; SELECT/WHEN = switch.
     D MODE            S              2  0
     D ZERO            S              5  0 INZ(0)
     D N               S              5  0 INZ(3)
     D MSG             S             52    VARYING
     D QA              DS                  QUALIFIED INZ
     D  I                            10I 0 DIM(3)
     D  P                             3P 0 DIM(3)
     D  C                             2    DIM(3)
     D  T                             2    INZ('ZZ')
     D X               S             10I 0 DIM(3)
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   EVAL      QA.I(1) = 3
     C                   EVAL      QA.I(2) = 2
     C                   EVAL      QA.I(3) = 1
     C                   EVAL      QA.P = 5
     C                   SELECT
      * 1-2: a part of the array that goes past its end: SORTA stops at
      * the end, EVAL fails
     C                   WHEN      MODE = 1
     C                   SORTA     %SUBARR(QA.I:2:N)
     C                   WHEN      MODE = 2
     C                   EVAL      %SUBARR(QA.I:2:N) = 7
      * 3-4: a division by zero, of the array and in the value
     C                   WHEN      MODE = 3
     C                   EVAL      QA.P /= ZERO
     C                   WHEN      MODE = 4
     C                   EVAL      QA.P = QA.P / ZERO
      * 5-6: a number with more digits than the elements have
     C                   WHEN      MODE = 5
     C                   EVAL      QA.P = 12345
     C                   WHEN      MODE = 6
     C                   EVAL      QA.P *= 1000
      * 7: *ZEROS into an array of strings (not run by the test: only the
      * old runtime fills it with zeros, jariko issue 1044)
     C                   WHEN      MODE = 7
     C                   EVAL      QA.C = *ZEROS
      * 8: a division by zero, caught: the array is as before
     C                   WHEN      MODE = 8
     C                   MONITOR
     C                   EVAL      QA.P /= ZERO
     C                   ON-ERROR
     C                   EVAL      MSG = 'CAUGHT'
     C     MSG           DSPLY
     C                   ENDMON
      * 9: a part of the array that starts before it
     C                   WHEN      MODE = 9
     C                   EVAL      X = %SUBARR(QA.I:ZERO:2)
     C                   ENDSL
     C                   EVAL      MSG = %CHAR(QA.I(1)) + ' '
     C                             + %CHAR(QA.I(2)) + ' '
     C                             + %CHAR(QA.I(3)) + ' '
     C                             + %CHAR(QA.P(1)) + ' '
     C                             + %CHAR(QA.P(3)) + ' [' + QA.C(1)
     C                             + QA.C(3) + '] ' + QA.T
     C     MSG           DSPLY
     C                   SETON                                        LR
