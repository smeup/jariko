      * NATIVE173: %EDITC and %EDITW with an edit code or an edit word
      * that is not a literal (a variable, a varying string, %SUBST of
      * a variable, a local of a procedure), in a loop, in the main
      * program
      * and in a procedure that runs natively; positive and negative
      * values with decimals. Run by
      * NativeRuntimeTest.editCodeAndEditWordNotLiteral, which expects
      * the same output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE172 (%EDITC and its edit codes) and
      * NATIVE171 (%EDITW: each 0 of the edit word ends the zero
      * suppression, blanks are replaced by the digits).
      * D = declarations (7 2 = 7 digits, 2 of them decimals; 1 = a
      * string of 1 character; DIM(4) = array of 4 elements, C(K) = its
      * K-th; CTDATA = its elements are the lines after ** at the end
      * of the source; VARYING = a string of variable length), C =
      * code; DO n K ... ENDDO = loop with K from 1 to n; EVAL =
      * assignment, + of strings joins them; DSPLY = the output the test
      * asserts on; SETON LR = end of program. PR/PI and P ... B/E = a
      * procedure, its D lines are its local data, VALUE = parameter
      * passed by value, RETURN = its value.
      *
      * The old runtime computes the number, then the code or the word,
      * then edits the number with it, as with a literal. %EDITC uses
      * the decimal format (the dot here); in an edit word the comma
      * and the dot are written as they are.
     DC                S              1    DIM(4) CTDATA
     DW                S             11    DIM(2) CTDATA
     DN                S              7  2 INZ(1234.56)
     DM                S              5  2 INZ(-98.7)
     DD                S              6  0 INZ(181226)
     DK                S              3  0
     DCK               S              1
     DWK               S             11
     DVW               S             20    VARYING INZ('   0,  -')
     DR                S             80    VARYING
     DED               PR            80    VARYING
     DpN                             10I 0 VALUE
      * One line per edit code CK = C(K) (1, J, 4 and Y; the parser
      * does not accept an array element as the code), each value in
      * brackets: N, M and D edited with it:
      * [ 1,234.56][ 98.70][181,226]
      * [ 1,234.56 ][ 98.70-][181,226 ]
      * [ 1234.56][ 98.70][181226]
      * [ 12/34/56][ 9/87/0][18/12/26]
      * (Y edits by the digits of the field, 5 for M: issue #931)
     C                   DO        4             K
     C                   EVAL      CK = C(K)
     C                   EVAL      R = '[' + %EDITC(N : CK) +
     C                             '][' + %EDITC(M : CK) +
     C                             '][' + %EDITC(D : CK) + ']'
     C     R             DSPLY
     C                   ENDDO
      * One line per edit word WK = W(K), with N - K, and M with VW,
      * and with its first 6 characters (%SUBST(VW : 1 : 6)):
      * [   1.233,56][  98,70-][ 987,0]
      * [  1.232,56 ][  98,70-][ 987,0]
     C                   DO        2             K
     C                   EVAL      WK = W(K)
     C                   EVAL      R = '[' + %EDITW(N - K : WK) +
     C                             '][' + %EDITW(M : VW) +
     C                             '][' + %EDITW(M : %SUBST(VW : 1 : 6)) + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   EVAL      R = ED(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * ED(n): for L from 1 to n, the local V (2.5 less at each turn),
      * edited with the local code CD, and plus the parameter, with the
      * local edit word WD, each in brackets:
      * [  2.50-][    ,50 ][  5.00-][   2,00-][  7.50-][   4,50-]
     PED               B
     DED               PI            80    VARYING
     DpN                             10I 0 VALUE
     DL                S             10I 0
     DV                S              5  2
     DCD               S              1    INZ('J')
     DWD               S              8    INZ('   0,  -')
     DOUT              S             80    VARYING
     C                   DO        pN            L
     C                   EVAL      V = V - 2.5
     C                   EVAL      OUT = OUT + '[' + %EDITC(V : CD) + ']['
     C                             + %EDITW(V + pN : WD) + ']'
     C                   ENDDO
     C                   RETURN    OUT
     PED               E
**
1
J
4
Y
**
    .  0,  
   .  0,  -
