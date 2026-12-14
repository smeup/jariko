      * %INTH of a string that is not a number: the same error with the
      * native runtime off and on. Run by NativeRuntimeTest. RPG notes:
      * fixed format, D = declarations (S: string; N: number), C = code.
      * %INTH = the number in the string rounded to an integer; EVAL =
      * assignment; DSPLY = displayed output; SETON LR = end of program.
     DS                S              8    INZ('12a45')
     DN                S              9  0
     C                   EVAL      N = %INTH(S)
     C     N             DSPLY
     C                   SETON                                        LR
