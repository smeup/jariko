      * An error in a statement the native runtime runs through the old
      * one (here SUBDUR): the same error with the native runtime as with
      * the old one, reported once. SUBDUR of two dates fails in the old
      * runtime (issue #891): once that is fixed, this program no longer
      * fails, and the test needs another error. Run by NativeRuntimeTest.
      * RPG notes: fixed format, D = declarations (D: date; N: number),
      * C = code. SUBDUR = difference of two dates (here in days, *D);
      * SETON LR = end of program.
     DD1               S               D   INZ(D'2024-01-31')
     DD2               S               D   INZ(D'2025-03-01')
     DN                S             15  0
     C     D2            SUBDUR    D1            N:*D
     C                   SETON                                        LR
