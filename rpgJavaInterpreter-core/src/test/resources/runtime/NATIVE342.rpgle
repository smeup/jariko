      * NATIVE342: a DO *HIVAL loop whose integer index overflows. The
      * index I is a 3-digit integer (3I 0, at most 127 in jariko's
      * old runtime too) and nothing leaves the loop: the program
      * fails when I cannot hold the next value. Run by
      * NativeRuntimeTest.doHivalIntegerIndexOverflow, which expects
      * the same error on both runtimes.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 3I 0 = integer of 3 digits); C = code; "DO limit
      * index" loops with index from 1 up to limit, adding 1 at every
      * pass; EVAL = assignment; SETON LR = end of program.
     D I               S              3I 0
     D T               S              5  0
     C                   DO        *HIVAL        I
     C                   EVAL      T = I
     C                   ENDDO
     C                   SETON                                        LR
