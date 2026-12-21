      * NATIVE297: a field of a QUALIFIED structure, zoned, whose
      * characters, written as a string, end with blanks ('12   '):
      * the old runtime refuses to read it ("Cannot coerce"), the same
      * error on both runtimes. Run by NativeRuntimeTest.
      * qualifiedZonedFieldEndingWithBlanks.
      *
      * RPG notes: see NATIVE294 (QD.S is a string over the number
      * QD.N).
     DQD               DS                  QUALIFIED
     D  N                             5  2
     D  S                             5    OVERLAY(N)
     DK                S              7  2
     C                   EVAL      QD.N = 1.5
     C                   EVAL      K = QD.N * 2
     C     K             DSPLY
      * '12' is completed with blanks: QD.N cannot be read
     C                   EVAL      QD.S = '12'
     C                   EVAL      K = QD.N * 2
     C     K             DSPLY
     C                   SETON                                        LR
