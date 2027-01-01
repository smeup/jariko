      * jariko #1096: TESTN of a character field. Each line shows the
      * indicators [HI LO EQ] (61 62 63). Every line run on IBM i (V7R5,
      * CCSID 280), which had the same bytes as hex literals: '{' and '}'
      * are x'C0' and x'D0' in Cp037, the code page of jariko.
      * Run by: evaluation/Ibmi1096Test
      * RPG notes: fixed format; D lines declare, C lines are code. TESTN
      * tests the characters of the result field and sets the indicators
      * in columns 71-76. A 1-character field takes no LO indicator
      * (compile error RNF7013). DSPLY is the output, SETON LR ends the
      * program.
     D MSG             S             52A    VARYING
     D C1              S              1A
     D C3              S              3A
     D C5              S              5A
     D V5              S              5A    VARYING
     D ARR             S              3A    DIM(2)
     D DS1             DS
     D  ZON                           3S 0
     D  ZCH                           3A   OVERLAY(ZON)
     D  SUB                           3A
     D X               S                   LIKE(SUB)
     D XA              S                   LIKE(SUB) DIM(2)
     D DS2             DS
     D  N2                            3A
      * 3 characters: digits and blanks give HI, LO or EQ; others none
     C                   EVAL      C3 = '123'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T01 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T02 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  1'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T03 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '   '
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T04 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'A12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T05 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '1 2'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T06 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12 '
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T07 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 1 '
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T08 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'J12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T09 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '1J2'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T10 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * Signed last digit is numeric; a sign or point elsewhere is not
     C                   EVAL      C3 = '12J'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T11 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12R'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T12 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12A'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T13 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12I'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T14 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '-12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T15 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12-'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T16 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '+12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T17 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '1.5'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T18 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '.5 '
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T19 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '1,5'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T20 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' -1'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T21 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 12'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T22 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 1J'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T23 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  J'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T24 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  A'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T25 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'J  '
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T26 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' A1'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T27 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 1.'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T28 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' AB'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T29 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'ABC'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T30 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' J1'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T31 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12{'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T32 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12}'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T33 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12A'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T34 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12I'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T35 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12R'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T36 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12~'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T37 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12£'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T38 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12÷'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T39 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12É'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T40 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12¹'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T42 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12³'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T43 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '12a'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T44 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  }'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T47 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  {'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T48 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '  0'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T49 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'A23'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T52 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'J23'
     C                   SETOFF                                       616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'T53 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * Indicators on before TESTN: the ones not matching are set off
     C                   EVAL      C3 = '123'
     C                   SETON                                        616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'ON1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = ' 12'
     C                   SETON                                        616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'ON2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '   '
     C                   SETON                                        616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'ON3 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = 'A12'
     C                   SETON                                        616263
     C                   TESTN                   C3                   616263
     C                   EVAL      MSG = 'ON4 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * 1 character: HI for a digit, signed too; EQ for a blank
     C                   EVAL      C1 = '5'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = ' '
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = 'J'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A3 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = 'A'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A4 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = '}'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A5 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = '{'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A6 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = 'A'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A7 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C1 = '-'
     C                   SETOFF                                       616263
     C                   TESTN                   C1                   61  63
     C                   EVAL      MSG = 'A8 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * 5 characters: leading blanks give LO
     C                   EVAL      C5 = '  12J'
     C                   SETOFF                                       616263
     C                   TESTN                   C5                   616263
     C                   EVAL      MSG = 'B1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C5 = ' 123 '
     C                   SETOFF                                       616263
     C                   TESTN                   C5                   616263
     C                   EVAL      MSG = 'B2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C5 = '1234R'
     C                   SETOFF                                       616263
     C                   TESTN                   C5                   616263
     C                   EVAL      MSG = 'B3 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C5 = '    J'
     C                   SETOFF                                       616263
     C                   TESTN                   C5                   616263
     C                   EVAL      MSG = 'B4 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      C5 = '  1 2'
     C                   SETOFF                                       616263
     C                   TESTN                   C5                   616263
     C                   EVAL      MSG = 'B5 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * Varying fields; an empty one counts as all blanks: EQ
     C                   EVAL      V5 = '12J'
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      V5 = ' 12'
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      V5 = ''
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V3 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      V5 = '  '
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V4 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      V5 = '123  '
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V5 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      V5 = 'A'
     C                   SETOFF                                       616263
     C                   TESTN                   V5                   616263
     C                   EVAL      MSG = 'V6 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      SUB = '12J'
     C                   SETOFF                                       616263
     C                   TESTN                   SUB                  616263
     C                   EVAL      MSG = 'P1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * Array element and type A subfields: same rules
     C                   EVAL      ARR(2) = '12J'
     C                   SETOFF                                       616263
     C                   TESTN                   ARR(2)               616263
     C                   EVAL      MSG = 'E1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      ZON = -12
     C                   SETOFF                                       616263
     C                   TESTN                   ZCH                  616263
     C                   EVAL      MSG = 'Z1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      ZON = 12
     C                   SETOFF                                       616263
     C                   TESTN                   ZCH                  616263
     C                   EVAL      MSG = 'Z2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      ZON = -120
     C                   SETOFF                                       616263
     C                   TESTN                   ZCH                  616263
     C                   EVAL      MSG = 'Z3 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   EVAL      ZON = 0
     C                   SETOFF                                       616263
     C                   TESTN                   ZCH                  616263
     C                   EVAL      MSG = 'Z4 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * Fields LIKE a type A subfield, never assigned: blank, EQ only
     C                   SETOFF                                       616263
     C                   TESTN                   X                    616263
     C                   EVAL      MSG = 'L1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   SETOFF                                       616263
     C                   TESTN                   XA(2)                616263
     C                   EVAL      MSG = 'L2 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
      * A whole data structure is tested as its characters: 12J, HI
     C                   EVAL      N2 = '12J'
     C                   SETOFF                                       616263
     C                   TESTN                   DS2                  616263
     C                   EVAL      MSG = 'D1 [' + *IN61 + *IN62 + *IN63 + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
