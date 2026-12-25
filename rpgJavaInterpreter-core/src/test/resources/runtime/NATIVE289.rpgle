      * NATIVE289: %CHAR of %DEC of a string that is not a number.
      * Run by NativeRuntimeTest.charOfDecOfInvalidString, which
      * expects the same error on both runtimes: status 00105
      * (invalid characters) for '1.5X', after the first DSPLY.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 10A = a string of 10 characters; VARYING = a string
      * as long as its value; INZ = initial value), C = code.
      * EVAL = assignment; DSPLY = displayed output; SETON LR = end of
      * program.
     DS                S             10A   INZ('1.5')
     DR                S             20A   VARYING
      * The first EVAL gives 1.5, the second fails
     C                   EVAL      R = %CHAR(%DEC(S:9:2))
     C     R             DSPLY
     C                   EVAL      S = '1.5X'
     C                   EVAL      R = %CHAR(%DEC(S:9:2))
     C     R             DSPLY
     C                   SETON                                        LR
