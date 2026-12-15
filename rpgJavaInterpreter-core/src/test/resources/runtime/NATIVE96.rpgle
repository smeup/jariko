      * An error in a statement the native runtime runs through the old
      * one (here SUBDUR): the same error with the native runtime as with
      * the old one, reported once. The difference of the two dates, 395
      * days, does not fit the 2 digits of N, so SUBDUR fails. Run by
      * NativeRuntimeTest. RPG notes: fixed format, D = declarations (D:
      * date; N: number of 2 digits), C = code. SUBDUR = difference of two
      * dates (here in days, *D); SETON LR = end of program.
     DD1               S               D   INZ(D'2024-01-31')
     DD2               S               D   INZ(D'2025-03-01')
     DN                S              2  0
     C     D2            SUBDUR    D1            N:*D
     C                   SETON                                        LR
