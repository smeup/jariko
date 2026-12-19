      * EVAL of *BLANKS, natively: the old runtime assigns it as CLEAR does,
      * coerced to the type of the target: blanks for a string (a varying one
      * gets its whole length of blanks), blanks for a string field of a data
      * structure, and blanks over a whole data structure, numeric fields
      * included. An array gets it element by element (it stays on the old
      * runtime). Run by NativeRuntimeTest, with the native runtime off and on:
      * the output must be the same. RPG notes: fixed format, D = declarations
      * (F: fixed-length string; V: varying string; DS: data structure with a
      * string field DA and a numeric field DN; A: array; K: number; R: varying
      * string), C = code. *BLANKS = blanks; %LEN = length; %CHAR = a value as
      * text; + of strings joins them; EVAL = assignment; DO = counted loop;
      * DSPLY = displayed output (what the test checks); SETON LR = end of
      * program.
     DF                S              4
     DV                S             10    VARYING
     DDS               DS
     D DA                             3
     D DN                             5  1
     DA                S              2    DIM(2)
     DK                S              9  0
     DR                S             80    VARYING
      * Twice: the values, then *BLANKS assigned to each
     C     1             DO        2             K
     C                   EVAL      F = 'abcd'
     C                   EVAL      V = 'xyz'
     C                   EVAL      DA = 'qrs'
     C                   EVAL      DN = 3.5 * K
     C                   EVAL      A(K) = 'zz'
     C                   EVAL      R = F + V + DA + %CHAR(DN)
     C     R             DSPLY
     C                   EVAL      F = *BLANKS
     C                   EVAL      V = *BLANKS
     C                   EVAL      DA = *BLANKS
     C                   EVAL      A = *BLANKS
     C                   EVAL      R = '[' + F + '][' + V + ']' +
     C                             %CHAR(%LEN(V)) + ' [' + DA + '] ' +
     C                             %CHAR(DN) + ' [' + A(1) + A(2) + ']'
     C     R             DSPLY
     C                   EVAL      DA = 'tuv'
     C                   EVAL      DS = *BLANKS
     C                   EVAL      R = '[' + DS + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
