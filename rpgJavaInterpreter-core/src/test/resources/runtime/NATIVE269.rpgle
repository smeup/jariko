      * NATIVE269: SUBST into a field of a QUALIFIED data structure
      * (DS.FIELD) from position 0 of factor 2, in a procedure, run by
      * NativeRuntimeTest.substIntoQualifiedFieldFails, which expects
      * the same error on both runtimes (the old runtime takes the
      * characters from index -1 and fails).
      *
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * QUALIFIED = its fields are named DS.FIELD), C = code. SUBST =
      * the characters of factor 2 from the position after the colon
      * written over the start of the result. CALLP = call of the
      * procedure P (P ... B to P ... E, PR = its prototype, PI = its
      * interface); SETON LR = end.
     DQD               DS                  QUALIFIED
     D  S                             6
     DK                S              3  0 INZ(0)
     DP                PR
     C                   CALLP     P()
     C                   SETON                                        LR
      * P: SUBST from position K (0): fails on both runtimes
     PP                B
     DP                PI
     C                   SUBST     'abc':K       QD.S
     PP                E
