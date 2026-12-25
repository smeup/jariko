      * NATIVE436: CABLT of an element of an array of characters with
      * *ZERO, as in JCODFISD (`CF(15) CABLT *ZERO`). Run by
      * NativeRuntimeTest.comparisonsWithZero, which expects the same
      * output on both runtimes: *ZERO has the length of the string
      * (jariko issue 1001), so the blank CF(1) is smaller, the CABLT
      * jumps to END and only the first DSPLY shows (1).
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
     DCF               S              1    DIM(3)
     DN                S              3  0
     C                   EVAL      N = 1
     C                   EVAL      CF(2) = '5'
     C     N             DSPLY
     C     CF(N)         CABLT     *ZERO         END
     C     N             DSPLY
     C     END           TAG
     C                   SETON                                        LR
