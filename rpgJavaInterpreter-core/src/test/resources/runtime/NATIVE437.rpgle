      * NATIVE437: CABEQ of a field of a data structure with *ZERO, as
      * in JCODFISD (`CF0615 CABEQ *ZERO`). Run by NativeRuntimeTest.
      * comparisonsWithZero, which expects the same output on both
      * runtimes: *ZERO has the length of the string (jariko issue
      * 1001), so '0000' is equal, the CABEQ jumps to END and only the
      * first DSPLY shows (1).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; DIM = array; DS = data structure, its
      * fields below it); C = code. X COMP Y = compares X with Y and sets
      * the indicators in the last columns (greater, less, equal); X CABxx
      * Y TAG = go to TAG when X compares to Y as xx says (LT less, EQ
      * equal); *ZERO = zeros; *IN51 = indicator 51; TAG = a label; EVAL =
      * assignment; DSPLY = output; SETON LR = end of program.
      * N, a number the native runtime holds, makes the program run
      * natively.
     DDS1              DS
     D F1                             4
     DN                S              3  0
     C                   EVAL      N = 1
     C                   EVAL      F1 = '0000'
     C     N             DSPLY
     C     F1            CABEQ     *ZERO         END
     C     N             DSPLY
     C     END           TAG
     C                   SETON                                        LR
