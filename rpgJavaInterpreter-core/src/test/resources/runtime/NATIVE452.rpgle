      * NATIVE452: CAT with a negative number of blanks in a variable,
      * which fails on the old runtime. Run by NativeRuntimeTest.
      * catNegativeBlanks, which expects the same error on both
      * runtimes: the native runtime hands the statement to the old one
      * before changing anything.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; a length alone = a string; 1 0 = a number of 1 digit;
      * INZ = the initial value); C = code. "A CAT B:N R" puts into R
      * the text A without its trailing blanks, N blanks, then B; DSPLY
      * = the output; SETON LR = end of program.
     DA                S              6    INZ('RPG')
     DB                S              6    INZ('IV')
     DR                S             12
     DN                S              1  0 INZ(-1)
     C     A             CAT       B:N           R
     C     R             DSPLY
     C                   SETON                                        LR
