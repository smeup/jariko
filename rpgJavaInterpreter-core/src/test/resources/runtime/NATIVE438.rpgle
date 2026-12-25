      * NATIVE438: EVAL reading unlimited strings (declared with length 0:
      * no fixed length) in concatenations and %TRIM, into an unlimited
      * string, a fixed-length string, a varying string and a field of a
      * data structure. Run by NativeRuntimeTest.unlimitedStringsRead
      * InConcatenations, which expects the same output on both runtimes
      * and no EVAL left to the old one but the KEPT one and the two that
      * add an indicator or a data structure to an unlimited string: the
      * old runtime fails there, the test does not run them (IF *IN01,
      * off).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; VARYING = variable length; DS = data
      * structure, its fields below it); C = code. EVAL = assignment; +
      * joins strings; %TRIM = without leading and trailing blanks; %CHAR
      * = a number as text; IF ... ENDIF = condition; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DU                S               0
     DV                S               0
     DF                S              8
     DR                S             60    VARYING
     DDS1              DS             0
     D FU                              0
     DN                S              3  0
     DS2               S             10
     DKEPTS            S             10
     DDSA              DS
     D FA                             3    INZ('dsa')
     C                   EVAL      N = 7
     C                   EVAL      U = '  ab  '
      * An unlimited string into itself, with strings: '  ab  cd7'
     C                   EVAL      U = U + 'cd' + %CHAR(N)
      * %TRIM of it, between strings: '[ab  cd7]'
     C                   EVAL      R = '[' + %TRIM(U) + ']'
     C     R             DSPLY
      * Into a fixed-length string of 8, cut: '  ab  cd'
     C                   EVAL      F = U
     C                   EVAL      R = '[' + F + ']'
     C     R             DSPLY
      * Into an unlimited field of a data structure and another unlimited
      * string, then both: '[  ab  cd7|x  ab  cd7]'
     C                   EVAL      FU = U
     C                   EVAL      V = 'x' + FU
     C                   EVAL      R = '[' + FU + '|' + V + ']'
     C     R             DSPLY
      * S2, named by a statement kept on the old runtime in a loop (the
      * old runtime holds it): '<x  ab  cd'
     C                   DO        1
     C                   EVAL      KEPTS = S2
     C                   ENDDO
     C                   EVAL      S2 = '<' + V
     C                   EVAL      R = S2
     C     R             DSPLY
      * An indicator or a data structure added to an unlimited string: the
      * old runtime fails there
     C                   IF        *IN01
     C                   EVAL      U = U + *IN01
     C                   EVAL      U = U + DSA
     C                   ENDIF
     C                   SETON                                        LR
