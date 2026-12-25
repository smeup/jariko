      * NATIVE451: CAT with the number of blanks in a variable, *LOVAL
      * and *HIVAL into a field of a data structure, *ON and *OFF into
      * elements of an indicator array, integers into elements of a
      * string array and %LEN into a long varying string. Run by
      * NativeRuntimeTest.catBlanksAndConstants, which expects the
      * same output on both runtimes and no statement left to the old
      * one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, DS = data structure with its fields on the lines that
      * follow; a length alone = a string; 1 0 = a number of 1 digit,
      * 3 1 = 3 digits, 1 of them decimal; N = indicator; DIM(n) = array
      * of n elements; VARYING = a string of varying length; INZ = the
      * initial value); C = code. "A CAT B:N R" puts into R the text A
      * without its trailing blanks, N blanks, then B; MOVE = copy;
      * EVAL = assignment; *LOVAL and *HIVAL = the lowest and highest
      * character in every position; %LEN = the length; %CHAR = a value
      * as text; IF/ENDIF; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DA                S              6    INZ('RPG')
     DB                S              6    INZ('IV')
     DR                S             12
     DN                S              1  0 INZ(2)
     DND               S              3  1 INZ(1.9)
     DDS1              DS
     D CF                             4
     D CG                             2
     DIN               S               N   DIM(3)
     DSA               S              4    DIM(2)
     DI                S              5  0 INZ(2)
     DL                S           5000    VARYING
     DT                S             40    VARYING
      * The count of blanks read from N, then from ND (its integer
      * part, 1); R keeps its 12 characters, CAT(P) completes it with
      * blanks. Expected: [RPG  IV     ] [RPG IV      ]
     C     A             CAT       B:N           R
     C                   EVAL      T = '[' + R + ']'
     C     A             CAT(P)    B:ND          R
     C                   EVAL      T = %TRIMR(T) + ' [' + R + ']'
     C     T             DSPLY
      * *LOVAL then *HIVAL into CF: x'00' then x'FF' in its 4 positions.
      * Expected: L H
     C                   EVAL      T = ''
     C                   EVAL      CF = *LOVAL
     C                   IF        CF = *LOVAL
     C                   EVAL      T = 'L'
     C                   ENDIF
     C                   EVAL      CF = *HIVAL
     C                   IF        CF = *HIVAL
     C                   EVAL      T = %TRIMR(T) + ' H'
     C                   ENDIF
     C     T             DSPLY
      * *ON into IN(I), *OFF into IN(1) after *ON, 12 and %ELEM into
      * the elements of SA. Expected: I010 [12  ][2   ]
     C                   EVAL      IN(1) = *ON
     C                   EVAL      IN(I) = *ON
     C                   EVAL      IN(1) = *OFF
     C                   EVAL      SA(1) = 12
     C                   EVAL      SA(I) = %ELEM(SA)
     C                   EVAL      T = 'I'
     C                   IF        IN(1) = *OFF AND IN(2) AND NOT IN(3)
     C                   EVAL      T = 'I010'
     C                   ENDIF
     C                   EVAL      T = T + ' [' + SA(1) + '][' + SA(2) + ']'
     C     T             DSPLY
      * %LEN of L into L itself (5000 characters long, the old runtime
      * holds it). Expected: 3 then 1
     C                   EVAL      L = 'abc'
     C                   EVAL      L = %LEN(L)
     C     L             DSPLY
     C                   EVAL      L = %LEN(L)
     C     L             DSPLY
     C                   SETON                                        LR
