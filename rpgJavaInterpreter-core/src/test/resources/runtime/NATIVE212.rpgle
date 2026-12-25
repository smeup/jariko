      * NATIVE212: DIV inside a procedure into a local integer, of a
      * quotient too large for it: the same error on both runtimes
      * (NativeRuntimeTest.divInProcedureTooLargeForAnInteger). An
      * integer of 3 digits and 1 byte holds up to 127: P1 divides 1000
      * by its parameter, 10 at the first pass (100, shown), 5 at the
      * second (200, which has 3 digits but does not fit the byte, so
      * the assignment fails). The divisor is a variable, so the native
      * runtime cannot know in advance that the quotient fits.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE211 (DIV).
      * 3I 0 declares an integer of 1 byte.
     DK                S              9  0
     DD                S              9  0
     DP1               PR
     DpD                              9  0 VALUE
     C     1             DO        2             K
     C                   EVAL      D = 15 - 5 * K
     C                   CALLP     P1(D)
     C                   ENDDO
     C                   SETON                                        LR
      * P1(d): 1000 divided by d into its local Q, shown
     PP1               B
     DP1               PI
     DpD                              9  0 VALUE
     DQ                S              3I 0
     C     1000          DIV       pD            Q
     C     Q             DSPLY
     PP1               E
