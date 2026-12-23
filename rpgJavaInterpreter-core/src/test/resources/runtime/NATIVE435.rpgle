      * NATIVE435: COMP of an indicator with *ZERO, as in JCODFISD
      * (`*IN51 COMP *ZERO`). Run by NativeRuntimeTest.comparisonsWith
      * ZeroThatFail, which expects the same error on both runtimes: the
      * old runtime cannot compare an indicator with *ZERO, and natively
      * the comparison is the same.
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
     DN                S              3  0
     C                   EVAL      N = 1
     C     N             DSPLY
     C     *IN51         COMP      *ZERO                                  51
     C     N             DSPLY
     C                   SETON                                        LR
