      * jariko #1112: the third parameter of %EDITC: *ASTFILL, *CURSYM and a
      * currency literal, with every edit code that accepts one. Every line
      * run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1112Test
      * RPG notes: fixed format; D lines declare, C lines are code; an
      * expression goes on in column 36 of the next line. *ASTFILL fills the
      * leading blanks with *, a currency symbol goes before the first digit
      * and makes the result one longer. DSPLY is the output the test asserts
      * on, SETON LR ends the program.
     D R               S             60    VARYING
     D A               S              7P 2
     D B               S              7P 2
     D C               S              7P 2
     D D               S              7P 2
     D E               S              5P 0
     D F               S              5P 0
     C                   EVAL      A = -1234.5
     C                   EVAL      B = 0
     C                   EVAL      C = 0.05
     C                   EVAL      D = 12345.67
     C                   EVAL      E = 0
     C                   EVAL      F = -7
      * 1N: edit code 1, without a third parameter; pairs of values
      * 1N1 gives [ 1,234.50|      .00]
     C                   EVAL      R = '1N1 [' +
     C                             %EDITC(A : '1') + '|' +
     C                             %EDITC(B : '1') + ']'
     C     R             DSPLY
      * 1N2 gives [      .05|12,345.67]
     C                   EVAL      R = '1N2 [' +
     C                             %EDITC(C : '1') + '|' +
     C                             %EDITC(D : '1') + ']'
     C     R             DSPLY
      * 1N3 gives [     0|     7]
     C                   EVAL      R = '1N3 [' +
     C                             %EDITC(E : '1') + '|' +
     C                             %EDITC(F : '1') + ']'
     C     R             DSPLY
      * 1A: edit code 1, *ASTFILL; pairs of values
      * 1A1 gives [*1,234.50|******.00]
     C                   EVAL      R = '1A1 [' +
     C                             %EDITC(A : '1' : *ASTFILL) + '|' +
     C                             %EDITC(B : '1' : *ASTFILL) + ']'
     C     R             DSPLY
      * 1A2 gives [******.05|12,345.67]
     C                   EVAL      R = '1A2 [' +
     C                             %EDITC(C : '1' : *ASTFILL) + '|' +
     C                             %EDITC(D : '1' : *ASTFILL) + ']'
     C     R             DSPLY
      * 1A3 gives [*****0|*****7]
     C                   EVAL      R = '1A3 [' +
     C                             %EDITC(E : '1' : *ASTFILL) + '|' +
     C                             %EDITC(F : '1' : *ASTFILL) + ']'
     C     R             DSPLY
      * 1C: edit code 1, *CURSYM; pairs of values
      * 1C1 gives [ $1,234.50|      $.00]
     C                   EVAL      R = '1C1 [' +
     C                             %EDITC(A : '1' : *CURSYM) + '|' +
     C                             %EDITC(B : '1' : *CURSYM) + ']'
     C     R             DSPLY
      * 1C2 gives [      $.05|$12,345.67]
     C                   EVAL      R = '1C2 [' +
     C                             %EDITC(C : '1' : *CURSYM) + '|' +
     C                             %EDITC(D : '1' : *CURSYM) + ']'
     C     R             DSPLY
      * 1C3 gives [     $0|     $7]
     C                   EVAL      R = '1C3 [' +
     C                             %EDITC(E : '1' : *CURSYM) + '|' +
     C                             %EDITC(F : '1' : *CURSYM) + ']'
     C     R             DSPLY
      * 1L: edit code 1, a currency literal; pairs of values
      * 1L1 gives [ £1,234.50|      £.00]
     C                   EVAL      R = '1L1 [' +
     C                             %EDITC(A : '1' : '£') + '|' +
     C                             %EDITC(B : '1' : '£') + ']'
     C     R             DSPLY
      * 1L2 gives [      £.05|£12,345.67]
     C                   EVAL      R = '1L2 [' +
     C                             %EDITC(C : '1' : '£') + '|' +
     C                             %EDITC(D : '1' : '£') + ']'
     C     R             DSPLY
      * 1L3 gives [     £0|     £7]
     C                   EVAL      R = '1L3 [' +
     C                             %EDITC(E : '1' : '£') + '|' +
     C                             %EDITC(F : '1' : '£') + ']'
     C     R             DSPLY
      * 2N: edit code 2, without a third parameter; pairs of values
      * 2N1 gives [ 1,234.50|         ]
     C                   EVAL      R = '2N1 [' +
     C                             %EDITC(A : '2') + '|' +
     C                             %EDITC(B : '2') + ']'
     C     R             DSPLY
      * 2N2 gives [      .05|12,345.67]
     C                   EVAL      R = '2N2 [' +
     C                             %EDITC(C : '2') + '|' +
     C                             %EDITC(D : '2') + ']'
     C     R             DSPLY
      * 2N3 gives [      |     7]
     C                   EVAL      R = '2N3 [' +
     C                             %EDITC(E : '2') + '|' +
     C                             %EDITC(F : '2') + ']'
     C     R             DSPLY
      * 2A: edit code 2, *ASTFILL; pairs of values
      * 2A1 gives [*1,234.50|*********]
     C                   EVAL      R = '2A1 [' +
     C                             %EDITC(A : '2' : *ASTFILL) + '|' +
     C                             %EDITC(B : '2' : *ASTFILL) + ']'
     C     R             DSPLY
      * 2A2 gives [******.05|12,345.67]
     C                   EVAL      R = '2A2 [' +
     C                             %EDITC(C : '2' : *ASTFILL) + '|' +
     C                             %EDITC(D : '2' : *ASTFILL) + ']'
     C     R             DSPLY
      * 2A3 gives [******|*****7]
     C                   EVAL      R = '2A3 [' +
     C                             %EDITC(E : '2' : *ASTFILL) + '|' +
     C                             %EDITC(F : '2' : *ASTFILL) + ']'
     C     R             DSPLY
      * 2C: edit code 2, *CURSYM; pairs of values
      * 2C1 gives [ $1,234.50|          ]
     C                   EVAL      R = '2C1 [' +
     C                             %EDITC(A : '2' : *CURSYM) + '|' +
     C                             %EDITC(B : '2' : *CURSYM) + ']'
     C     R             DSPLY
      * 2C2 gives [      $.05|$12,345.67]
     C                   EVAL      R = '2C2 [' +
     C                             %EDITC(C : '2' : *CURSYM) + '|' +
     C                             %EDITC(D : '2' : *CURSYM) + ']'
     C     R             DSPLY
      * 2C3 gives [       |     $7]
     C                   EVAL      R = '2C3 [' +
     C                             %EDITC(E : '2' : *CURSYM) + '|' +
     C                             %EDITC(F : '2' : *CURSYM) + ']'
     C     R             DSPLY
      * 2L: edit code 2, a currency literal; pairs of values
      * 2L1 gives [ £1,234.50|          ]
     C                   EVAL      R = '2L1 [' +
     C                             %EDITC(A : '2' : '£') + '|' +
     C                             %EDITC(B : '2' : '£') + ']'
     C     R             DSPLY
      * 2L2 gives [      £.05|£12,345.67]
     C                   EVAL      R = '2L2 [' +
     C                             %EDITC(C : '2' : '£') + '|' +
     C                             %EDITC(D : '2' : '£') + ']'
     C     R             DSPLY
      * 2L3 gives [       |     £7]
     C                   EVAL      R = '2L3 [' +
     C                             %EDITC(E : '2' : '£') + '|' +
     C                             %EDITC(F : '2' : '£') + ']'
     C     R             DSPLY
      * 3N: edit code 3, without a third parameter; pairs of values
      * 3N1 gives [ 1234.50|     .00]
     C                   EVAL      R = '3N1 [' +
     C                             %EDITC(A : '3') + '|' +
     C                             %EDITC(B : '3') + ']'
     C     R             DSPLY
      * 3N2 gives [     .05|12345.67]
     C                   EVAL      R = '3N2 [' +
     C                             %EDITC(C : '3') + '|' +
     C                             %EDITC(D : '3') + ']'
     C     R             DSPLY
      * 3N3 gives [    0|    7]
     C                   EVAL      R = '3N3 [' +
     C                             %EDITC(E : '3') + '|' +
     C                             %EDITC(F : '3') + ']'
     C     R             DSPLY
      * 3A: edit code 3, *ASTFILL; pairs of values
      * 3A1 gives [*1234.50|*****.00]
     C                   EVAL      R = '3A1 [' +
     C                             %EDITC(A : '3' : *ASTFILL) + '|' +
     C                             %EDITC(B : '3' : *ASTFILL) + ']'
     C     R             DSPLY
      * 3A2 gives [*****.05|12345.67]
     C                   EVAL      R = '3A2 [' +
     C                             %EDITC(C : '3' : *ASTFILL) + '|' +
     C                             %EDITC(D : '3' : *ASTFILL) + ']'
     C     R             DSPLY
      * 3A3 gives [****0|****7]
     C                   EVAL      R = '3A3 [' +
     C                             %EDITC(E : '3' : *ASTFILL) + '|' +
     C                             %EDITC(F : '3' : *ASTFILL) + ']'
     C     R             DSPLY
      * 3C: edit code 3, *CURSYM; pairs of values
      * 3C1 gives [ $1234.50|     $.00]
     C                   EVAL      R = '3C1 [' +
     C                             %EDITC(A : '3' : *CURSYM) + '|' +
     C                             %EDITC(B : '3' : *CURSYM) + ']'
     C     R             DSPLY
      * 3C2 gives [     $.05|$12345.67]
     C                   EVAL      R = '3C2 [' +
     C                             %EDITC(C : '3' : *CURSYM) + '|' +
     C                             %EDITC(D : '3' : *CURSYM) + ']'
     C     R             DSPLY
      * 3C3 gives [    $0|    $7]
     C                   EVAL      R = '3C3 [' +
     C                             %EDITC(E : '3' : *CURSYM) + '|' +
     C                             %EDITC(F : '3' : *CURSYM) + ']'
     C     R             DSPLY
      * 3L: edit code 3, a currency literal; pairs of values
      * 3L1 gives [ £1234.50|     £.00]
     C                   EVAL      R = '3L1 [' +
     C                             %EDITC(A : '3' : '£') + '|' +
     C                             %EDITC(B : '3' : '£') + ']'
     C     R             DSPLY
      * 3L2 gives [     £.05|£12345.67]
     C                   EVAL      R = '3L2 [' +
     C                             %EDITC(C : '3' : '£') + '|' +
     C                             %EDITC(D : '3' : '£') + ']'
     C     R             DSPLY
      * 3L3 gives [    £0|    £7]
     C                   EVAL      R = '3L3 [' +
     C                             %EDITC(E : '3' : '£') + '|' +
     C                             %EDITC(F : '3' : '£') + ']'
     C     R             DSPLY
      * 4N: edit code 4, without a third parameter; pairs of values
      * 4N1 gives [ 1234.50|        ]
     C                   EVAL      R = '4N1 [' +
     C                             %EDITC(A : '4') + '|' +
     C                             %EDITC(B : '4') + ']'
     C     R             DSPLY
      * 4N2 gives [     .05|12345.67]
     C                   EVAL      R = '4N2 [' +
     C                             %EDITC(C : '4') + '|' +
     C                             %EDITC(D : '4') + ']'
     C     R             DSPLY
      * 4N3 gives [     |    7]
     C                   EVAL      R = '4N3 [' +
     C                             %EDITC(E : '4') + '|' +
     C                             %EDITC(F : '4') + ']'
     C     R             DSPLY
      * 4A: edit code 4, *ASTFILL; pairs of values
      * 4A1 gives [*1234.50|********]
     C                   EVAL      R = '4A1 [' +
     C                             %EDITC(A : '4' : *ASTFILL) + '|' +
     C                             %EDITC(B : '4' : *ASTFILL) + ']'
     C     R             DSPLY
      * 4A2 gives [*****.05|12345.67]
     C                   EVAL      R = '4A2 [' +
     C                             %EDITC(C : '4' : *ASTFILL) + '|' +
     C                             %EDITC(D : '4' : *ASTFILL) + ']'
     C     R             DSPLY
      * 4A3 gives [*****|****7]
     C                   EVAL      R = '4A3 [' +
     C                             %EDITC(E : '4' : *ASTFILL) + '|' +
     C                             %EDITC(F : '4' : *ASTFILL) + ']'
     C     R             DSPLY
      * 4C: edit code 4, *CURSYM; pairs of values
      * 4C1 gives [ $1234.50|         ]
     C                   EVAL      R = '4C1 [' +
     C                             %EDITC(A : '4' : *CURSYM) + '|' +
     C                             %EDITC(B : '4' : *CURSYM) + ']'
     C     R             DSPLY
      * 4C2 gives [     $.05|$12345.67]
     C                   EVAL      R = '4C2 [' +
     C                             %EDITC(C : '4' : *CURSYM) + '|' +
     C                             %EDITC(D : '4' : *CURSYM) + ']'
     C     R             DSPLY
      * 4C3 gives [      |    $7]
     C                   EVAL      R = '4C3 [' +
     C                             %EDITC(E : '4' : *CURSYM) + '|' +
     C                             %EDITC(F : '4' : *CURSYM) + ']'
     C     R             DSPLY
      * 4L: edit code 4, a currency literal; pairs of values
      * 4L1 gives [ £1234.50|         ]
     C                   EVAL      R = '4L1 [' +
     C                             %EDITC(A : '4' : '£') + '|' +
     C                             %EDITC(B : '4' : '£') + ']'
     C     R             DSPLY
      * 4L2 gives [     £.05|£12345.67]
     C                   EVAL      R = '4L2 [' +
     C                             %EDITC(C : '4' : '£') + '|' +
     C                             %EDITC(D : '4' : '£') + ']'
     C     R             DSPLY
      * 4L3 gives [      |    £7]
     C                   EVAL      R = '4L3 [' +
     C                             %EDITC(E : '4' : '£') + '|' +
     C                             %EDITC(F : '4' : '£') + ']'
     C     R             DSPLY
      * AN: edit code A, without a third parameter; pairs of values
      * AN1 gives [ 1,234.50CR|      .00  ]
     C                   EVAL      R = 'AN1 [' +
     C                             %EDITC(A : 'A') + '|' +
     C                             %EDITC(B : 'A') + ']'
     C     R             DSPLY
      * AN2 gives [      .05  |12,345.67  ]
     C                   EVAL      R = 'AN2 [' +
     C                             %EDITC(C : 'A') + '|' +
     C                             %EDITC(D : 'A') + ']'
     C     R             DSPLY
      * AN3 gives [     0  |     7CR]
     C                   EVAL      R = 'AN3 [' +
     C                             %EDITC(E : 'A') + '|' +
     C                             %EDITC(F : 'A') + ']'
     C     R             DSPLY
      * AA: edit code A, *ASTFILL; pairs of values
      * AA1 gives [*1,234.50CR|******.00  ]
     C                   EVAL      R = 'AA1 [' +
     C                             %EDITC(A : 'A' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'A' : *ASTFILL) + ']'
     C     R             DSPLY
      * AA2 gives [******.05  |12,345.67  ]
     C                   EVAL      R = 'AA2 [' +
     C                             %EDITC(C : 'A' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'A' : *ASTFILL) + ']'
     C     R             DSPLY
      * AA3 gives [*****0  |*****7CR]
     C                   EVAL      R = 'AA3 [' +
     C                             %EDITC(E : 'A' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'A' : *ASTFILL) + ']'
     C     R             DSPLY
      * AC: edit code A, *CURSYM; pairs of values
      * AC1 gives [ $1,234.50CR|      $.00  ]
     C                   EVAL      R = 'AC1 [' +
     C                             %EDITC(A : 'A' : *CURSYM) + '|' +
     C                             %EDITC(B : 'A' : *CURSYM) + ']'
     C     R             DSPLY
      * AC2 gives [      $.05  |$12,345.67  ]
     C                   EVAL      R = 'AC2 [' +
     C                             %EDITC(C : 'A' : *CURSYM) + '|' +
     C                             %EDITC(D : 'A' : *CURSYM) + ']'
     C     R             DSPLY
      * AC3 gives [     $0  |     $7CR]
     C                   EVAL      R = 'AC3 [' +
     C                             %EDITC(E : 'A' : *CURSYM) + '|' +
     C                             %EDITC(F : 'A' : *CURSYM) + ']'
     C     R             DSPLY
      * AL: edit code A, a currency literal; pairs of values
      * AL1 gives [ £1,234.50CR|      £.00  ]
     C                   EVAL      R = 'AL1 [' +
     C                             %EDITC(A : 'A' : '£') + '|' +
     C                             %EDITC(B : 'A' : '£') + ']'
     C     R             DSPLY
      * AL2 gives [      £.05  |£12,345.67  ]
     C                   EVAL      R = 'AL2 [' +
     C                             %EDITC(C : 'A' : '£') + '|' +
     C                             %EDITC(D : 'A' : '£') + ']'
     C     R             DSPLY
      * AL3 gives [     £0  |     £7CR]
     C                   EVAL      R = 'AL3 [' +
     C                             %EDITC(E : 'A' : '£') + '|' +
     C                             %EDITC(F : 'A' : '£') + ']'
     C     R             DSPLY
      * BN: edit code B, without a third parameter; pairs of values
      * BN1 gives [ 1,234.50CR|           ]
     C                   EVAL      R = 'BN1 [' +
     C                             %EDITC(A : 'B') + '|' +
     C                             %EDITC(B : 'B') + ']'
     C     R             DSPLY
      * BN2 gives [      .05  |12,345.67  ]
     C                   EVAL      R = 'BN2 [' +
     C                             %EDITC(C : 'B') + '|' +
     C                             %EDITC(D : 'B') + ']'
     C     R             DSPLY
      * BN3 gives [        |     7CR]
     C                   EVAL      R = 'BN3 [' +
     C                             %EDITC(E : 'B') + '|' +
     C                             %EDITC(F : 'B') + ']'
     C     R             DSPLY
      * BA: edit code B, *ASTFILL; pairs of values
      * BA1 gives [*1,234.50CR|*********  ]
     C                   EVAL      R = 'BA1 [' +
     C                             %EDITC(A : 'B' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'B' : *ASTFILL) + ']'
     C     R             DSPLY
      * BA2 gives [******.05  |12,345.67  ]
     C                   EVAL      R = 'BA2 [' +
     C                             %EDITC(C : 'B' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'B' : *ASTFILL) + ']'
     C     R             DSPLY
      * BA3 gives [******  |*****7CR]
     C                   EVAL      R = 'BA3 [' +
     C                             %EDITC(E : 'B' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'B' : *ASTFILL) + ']'
     C     R             DSPLY
      * BC: edit code B, *CURSYM; pairs of values
      * BC1 gives [ $1,234.50CR|            ]
     C                   EVAL      R = 'BC1 [' +
     C                             %EDITC(A : 'B' : *CURSYM) + '|' +
     C                             %EDITC(B : 'B' : *CURSYM) + ']'
     C     R             DSPLY
      * BC2 gives [      $.05  |$12,345.67  ]
     C                   EVAL      R = 'BC2 [' +
     C                             %EDITC(C : 'B' : *CURSYM) + '|' +
     C                             %EDITC(D : 'B' : *CURSYM) + ']'
     C     R             DSPLY
      * BC3 gives [         |     $7CR]
     C                   EVAL      R = 'BC3 [' +
     C                             %EDITC(E : 'B' : *CURSYM) + '|' +
     C                             %EDITC(F : 'B' : *CURSYM) + ']'
     C     R             DSPLY
      * BL: edit code B, a currency literal; pairs of values
      * BL1 gives [ £1,234.50CR|            ]
     C                   EVAL      R = 'BL1 [' +
     C                             %EDITC(A : 'B' : '£') + '|' +
     C                             %EDITC(B : 'B' : '£') + ']'
     C     R             DSPLY
      * BL2 gives [      £.05  |£12,345.67  ]
     C                   EVAL      R = 'BL2 [' +
     C                             %EDITC(C : 'B' : '£') + '|' +
     C                             %EDITC(D : 'B' : '£') + ']'
     C     R             DSPLY
      * BL3 gives [         |     £7CR]
     C                   EVAL      R = 'BL3 [' +
     C                             %EDITC(E : 'B' : '£') + '|' +
     C                             %EDITC(F : 'B' : '£') + ']'
     C     R             DSPLY
      * CN: edit code C, without a third parameter; pairs of values
      * CN1 gives [ 1234.50CR|     .00  ]
     C                   EVAL      R = 'CN1 [' +
     C                             %EDITC(A : 'C') + '|' +
     C                             %EDITC(B : 'C') + ']'
     C     R             DSPLY
      * CN2 gives [     .05  |12345.67  ]
     C                   EVAL      R = 'CN2 [' +
     C                             %EDITC(C : 'C') + '|' +
     C                             %EDITC(D : 'C') + ']'
     C     R             DSPLY
      * CN3 gives [    0  |    7CR]
     C                   EVAL      R = 'CN3 [' +
     C                             %EDITC(E : 'C') + '|' +
     C                             %EDITC(F : 'C') + ']'
     C     R             DSPLY
      * CA: edit code C, *ASTFILL; pairs of values
      * CA1 gives [*1234.50CR|*****.00  ]
     C                   EVAL      R = 'CA1 [' +
     C                             %EDITC(A : 'C' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'C' : *ASTFILL) + ']'
     C     R             DSPLY
      * CA2 gives [*****.05  |12345.67  ]
     C                   EVAL      R = 'CA2 [' +
     C                             %EDITC(C : 'C' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'C' : *ASTFILL) + ']'
     C     R             DSPLY
      * CA3 gives [****0  |****7CR]
     C                   EVAL      R = 'CA3 [' +
     C                             %EDITC(E : 'C' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'C' : *ASTFILL) + ']'
     C     R             DSPLY
      * CC: edit code C, *CURSYM; pairs of values
      * CC1 gives [ $1234.50CR|     $.00  ]
     C                   EVAL      R = 'CC1 [' +
     C                             %EDITC(A : 'C' : *CURSYM) + '|' +
     C                             %EDITC(B : 'C' : *CURSYM) + ']'
     C     R             DSPLY
      * CC2 gives [     $.05  |$12345.67  ]
     C                   EVAL      R = 'CC2 [' +
     C                             %EDITC(C : 'C' : *CURSYM) + '|' +
     C                             %EDITC(D : 'C' : *CURSYM) + ']'
     C     R             DSPLY
      * CC3 gives [    $0  |    $7CR]
     C                   EVAL      R = 'CC3 [' +
     C                             %EDITC(E : 'C' : *CURSYM) + '|' +
     C                             %EDITC(F : 'C' : *CURSYM) + ']'
     C     R             DSPLY
      * CL: edit code C, a currency literal; pairs of values
      * CL1 gives [ £1234.50CR|     £.00  ]
     C                   EVAL      R = 'CL1 [' +
     C                             %EDITC(A : 'C' : '£') + '|' +
     C                             %EDITC(B : 'C' : '£') + ']'
     C     R             DSPLY
      * CL2 gives [     £.05  |£12345.67  ]
     C                   EVAL      R = 'CL2 [' +
     C                             %EDITC(C : 'C' : '£') + '|' +
     C                             %EDITC(D : 'C' : '£') + ']'
     C     R             DSPLY
      * CL3 gives [    £0  |    £7CR]
     C                   EVAL      R = 'CL3 [' +
     C                             %EDITC(E : 'C' : '£') + '|' +
     C                             %EDITC(F : 'C' : '£') + ']'
     C     R             DSPLY
      * DN: edit code D, without a third parameter; pairs of values
      * DN1 gives [ 1234.50CR|          ]
     C                   EVAL      R = 'DN1 [' +
     C                             %EDITC(A : 'D') + '|' +
     C                             %EDITC(B : 'D') + ']'
     C     R             DSPLY
      * DN2 gives [     .05  |12345.67  ]
     C                   EVAL      R = 'DN2 [' +
     C                             %EDITC(C : 'D') + '|' +
     C                             %EDITC(D : 'D') + ']'
     C     R             DSPLY
      * DN3 gives [       |    7CR]
     C                   EVAL      R = 'DN3 [' +
     C                             %EDITC(E : 'D') + '|' +
     C                             %EDITC(F : 'D') + ']'
     C     R             DSPLY
      * DA: edit code D, *ASTFILL; pairs of values
      * DA1 gives [*1234.50CR|********  ]
     C                   EVAL      R = 'DA1 [' +
     C                             %EDITC(A : 'D' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'D' : *ASTFILL) + ']'
     C     R             DSPLY
      * DA2 gives [*****.05  |12345.67  ]
     C                   EVAL      R = 'DA2 [' +
     C                             %EDITC(C : 'D' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'D' : *ASTFILL) + ']'
     C     R             DSPLY
      * DA3 gives [*****  |****7CR]
     C                   EVAL      R = 'DA3 [' +
     C                             %EDITC(E : 'D' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'D' : *ASTFILL) + ']'
     C     R             DSPLY
      * DC: edit code D, *CURSYM; pairs of values
      * DC1 gives [ $1234.50CR|           ]
     C                   EVAL      R = 'DC1 [' +
     C                             %EDITC(A : 'D' : *CURSYM) + '|' +
     C                             %EDITC(B : 'D' : *CURSYM) + ']'
     C     R             DSPLY
      * DC2 gives [     $.05  |$12345.67  ]
     C                   EVAL      R = 'DC2 [' +
     C                             %EDITC(C : 'D' : *CURSYM) + '|' +
     C                             %EDITC(D : 'D' : *CURSYM) + ']'
     C     R             DSPLY
      * DC3 gives [        |    $7CR]
     C                   EVAL      R = 'DC3 [' +
     C                             %EDITC(E : 'D' : *CURSYM) + '|' +
     C                             %EDITC(F : 'D' : *CURSYM) + ']'
     C     R             DSPLY
      * DL: edit code D, a currency literal; pairs of values
      * DL1 gives [ £1234.50CR|           ]
     C                   EVAL      R = 'DL1 [' +
     C                             %EDITC(A : 'D' : '£') + '|' +
     C                             %EDITC(B : 'D' : '£') + ']'
     C     R             DSPLY
      * DL2 gives [     £.05  |£12345.67  ]
     C                   EVAL      R = 'DL2 [' +
     C                             %EDITC(C : 'D' : '£') + '|' +
     C                             %EDITC(D : 'D' : '£') + ']'
     C     R             DSPLY
      * DL3 gives [        |    £7CR]
     C                   EVAL      R = 'DL3 [' +
     C                             %EDITC(E : 'D' : '£') + '|' +
     C                             %EDITC(F : 'D' : '£') + ']'
     C     R             DSPLY
      * JN: edit code J, without a third parameter; pairs of values
      * JN1 gives [ 1,234.50-|      .00 ]
     C                   EVAL      R = 'JN1 [' +
     C                             %EDITC(A : 'J') + '|' +
     C                             %EDITC(B : 'J') + ']'
     C     R             DSPLY
      * JN2 gives [      .05 |12,345.67 ]
     C                   EVAL      R = 'JN2 [' +
     C                             %EDITC(C : 'J') + '|' +
     C                             %EDITC(D : 'J') + ']'
     C     R             DSPLY
      * JN3 gives [     0 |     7-]
     C                   EVAL      R = 'JN3 [' +
     C                             %EDITC(E : 'J') + '|' +
     C                             %EDITC(F : 'J') + ']'
     C     R             DSPLY
      * JA: edit code J, *ASTFILL; pairs of values
      * JA1 gives [*1,234.50-|******.00 ]
     C                   EVAL      R = 'JA1 [' +
     C                             %EDITC(A : 'J' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'J' : *ASTFILL) + ']'
     C     R             DSPLY
      * JA2 gives [******.05 |12,345.67 ]
     C                   EVAL      R = 'JA2 [' +
     C                             %EDITC(C : 'J' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'J' : *ASTFILL) + ']'
     C     R             DSPLY
      * JA3 gives [*****0 |*****7-]
     C                   EVAL      R = 'JA3 [' +
     C                             %EDITC(E : 'J' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'J' : *ASTFILL) + ']'
     C     R             DSPLY
      * JC: edit code J, *CURSYM; pairs of values
      * JC1 gives [ $1,234.50-|      $.00 ]
     C                   EVAL      R = 'JC1 [' +
     C                             %EDITC(A : 'J' : *CURSYM) + '|' +
     C                             %EDITC(B : 'J' : *CURSYM) + ']'
     C     R             DSPLY
      * JC2 gives [      $.05 |$12,345.67 ]
     C                   EVAL      R = 'JC2 [' +
     C                             %EDITC(C : 'J' : *CURSYM) + '|' +
     C                             %EDITC(D : 'J' : *CURSYM) + ']'
     C     R             DSPLY
      * JC3 gives [     $0 |     $7-]
     C                   EVAL      R = 'JC3 [' +
     C                             %EDITC(E : 'J' : *CURSYM) + '|' +
     C                             %EDITC(F : 'J' : *CURSYM) + ']'
     C     R             DSPLY
      * JL: edit code J, a currency literal; pairs of values
      * JL1 gives [ £1,234.50-|      £.00 ]
     C                   EVAL      R = 'JL1 [' +
     C                             %EDITC(A : 'J' : '£') + '|' +
     C                             %EDITC(B : 'J' : '£') + ']'
     C     R             DSPLY
      * JL2 gives [      £.05 |£12,345.67 ]
     C                   EVAL      R = 'JL2 [' +
     C                             %EDITC(C : 'J' : '£') + '|' +
     C                             %EDITC(D : 'J' : '£') + ']'
     C     R             DSPLY
      * JL3 gives [     £0 |     £7-]
     C                   EVAL      R = 'JL3 [' +
     C                             %EDITC(E : 'J' : '£') + '|' +
     C                             %EDITC(F : 'J' : '£') + ']'
     C     R             DSPLY
      * KN: edit code K, without a third parameter; pairs of values
      * KN1 gives [ 1,234.50-|          ]
     C                   EVAL      R = 'KN1 [' +
     C                             %EDITC(A : 'K') + '|' +
     C                             %EDITC(B : 'K') + ']'
     C     R             DSPLY
      * KN2 gives [      .05 |12,345.67 ]
     C                   EVAL      R = 'KN2 [' +
     C                             %EDITC(C : 'K') + '|' +
     C                             %EDITC(D : 'K') + ']'
     C     R             DSPLY
      * KN3 gives [       |     7-]
     C                   EVAL      R = 'KN3 [' +
     C                             %EDITC(E : 'K') + '|' +
     C                             %EDITC(F : 'K') + ']'
     C     R             DSPLY
      * KA: edit code K, *ASTFILL; pairs of values
      * KA1 gives [*1,234.50-|********* ]
     C                   EVAL      R = 'KA1 [' +
     C                             %EDITC(A : 'K' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'K' : *ASTFILL) + ']'
     C     R             DSPLY
      * KA2 gives [******.05 |12,345.67 ]
     C                   EVAL      R = 'KA2 [' +
     C                             %EDITC(C : 'K' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'K' : *ASTFILL) + ']'
     C     R             DSPLY
      * KA3 gives [****** |*****7-]
     C                   EVAL      R = 'KA3 [' +
     C                             %EDITC(E : 'K' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'K' : *ASTFILL) + ']'
     C     R             DSPLY
      * KC: edit code K, *CURSYM; pairs of values
      * KC1 gives [ $1,234.50-|           ]
     C                   EVAL      R = 'KC1 [' +
     C                             %EDITC(A : 'K' : *CURSYM) + '|' +
     C                             %EDITC(B : 'K' : *CURSYM) + ']'
     C     R             DSPLY
      * KC2 gives [      $.05 |$12,345.67 ]
     C                   EVAL      R = 'KC2 [' +
     C                             %EDITC(C : 'K' : *CURSYM) + '|' +
     C                             %EDITC(D : 'K' : *CURSYM) + ']'
     C     R             DSPLY
      * KC3 gives [        |     $7-]
     C                   EVAL      R = 'KC3 [' +
     C                             %EDITC(E : 'K' : *CURSYM) + '|' +
     C                             %EDITC(F : 'K' : *CURSYM) + ']'
     C     R             DSPLY
      * KL: edit code K, a currency literal; pairs of values
      * KL1 gives [ £1,234.50-|           ]
     C                   EVAL      R = 'KL1 [' +
     C                             %EDITC(A : 'K' : '£') + '|' +
     C                             %EDITC(B : 'K' : '£') + ']'
     C     R             DSPLY
      * KL2 gives [      £.05 |£12,345.67 ]
     C                   EVAL      R = 'KL2 [' +
     C                             %EDITC(C : 'K' : '£') + '|' +
     C                             %EDITC(D : 'K' : '£') + ']'
     C     R             DSPLY
      * KL3 gives [        |     £7-]
     C                   EVAL      R = 'KL3 [' +
     C                             %EDITC(E : 'K' : '£') + '|' +
     C                             %EDITC(F : 'K' : '£') + ']'
     C     R             DSPLY
      * LN: edit code L, without a third parameter; pairs of values
      * LN1 gives [ 1234.50-|     .00 ]
     C                   EVAL      R = 'LN1 [' +
     C                             %EDITC(A : 'L') + '|' +
     C                             %EDITC(B : 'L') + ']'
     C     R             DSPLY
      * LN2 gives [     .05 |12345.67 ]
     C                   EVAL      R = 'LN2 [' +
     C                             %EDITC(C : 'L') + '|' +
     C                             %EDITC(D : 'L') + ']'
     C     R             DSPLY
      * LN3 gives [    0 |    7-]
     C                   EVAL      R = 'LN3 [' +
     C                             %EDITC(E : 'L') + '|' +
     C                             %EDITC(F : 'L') + ']'
     C     R             DSPLY
      * LA: edit code L, *ASTFILL; pairs of values
      * LA1 gives [*1234.50-|*****.00 ]
     C                   EVAL      R = 'LA1 [' +
     C                             %EDITC(A : 'L' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'L' : *ASTFILL) + ']'
     C     R             DSPLY
      * LA2 gives [*****.05 |12345.67 ]
     C                   EVAL      R = 'LA2 [' +
     C                             %EDITC(C : 'L' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'L' : *ASTFILL) + ']'
     C     R             DSPLY
      * LA3 gives [****0 |****7-]
     C                   EVAL      R = 'LA3 [' +
     C                             %EDITC(E : 'L' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'L' : *ASTFILL) + ']'
     C     R             DSPLY
      * LC: edit code L, *CURSYM; pairs of values
      * LC1 gives [ $1234.50-|     $.00 ]
     C                   EVAL      R = 'LC1 [' +
     C                             %EDITC(A : 'L' : *CURSYM) + '|' +
     C                             %EDITC(B : 'L' : *CURSYM) + ']'
     C     R             DSPLY
      * LC2 gives [     $.05 |$12345.67 ]
     C                   EVAL      R = 'LC2 [' +
     C                             %EDITC(C : 'L' : *CURSYM) + '|' +
     C                             %EDITC(D : 'L' : *CURSYM) + ']'
     C     R             DSPLY
      * LC3 gives [    $0 |    $7-]
     C                   EVAL      R = 'LC3 [' +
     C                             %EDITC(E : 'L' : *CURSYM) + '|' +
     C                             %EDITC(F : 'L' : *CURSYM) + ']'
     C     R             DSPLY
      * LL: edit code L, a currency literal; pairs of values
      * LL1 gives [ £1234.50-|     £.00 ]
     C                   EVAL      R = 'LL1 [' +
     C                             %EDITC(A : 'L' : '£') + '|' +
     C                             %EDITC(B : 'L' : '£') + ']'
     C     R             DSPLY
      * LL2 gives [     £.05 |£12345.67 ]
     C                   EVAL      R = 'LL2 [' +
     C                             %EDITC(C : 'L' : '£') + '|' +
     C                             %EDITC(D : 'L' : '£') + ']'
     C     R             DSPLY
      * LL3 gives [    £0 |    £7-]
     C                   EVAL      R = 'LL3 [' +
     C                             %EDITC(E : 'L' : '£') + '|' +
     C                             %EDITC(F : 'L' : '£') + ']'
     C     R             DSPLY
      * MN: edit code M, without a third parameter; pairs of values
      * MN1 gives [ 1234.50-|         ]
     C                   EVAL      R = 'MN1 [' +
     C                             %EDITC(A : 'M') + '|' +
     C                             %EDITC(B : 'M') + ']'
     C     R             DSPLY
      * MN2 gives [     .05 |12345.67 ]
     C                   EVAL      R = 'MN2 [' +
     C                             %EDITC(C : 'M') + '|' +
     C                             %EDITC(D : 'M') + ']'
     C     R             DSPLY
      * MN3 gives [      |    7-]
     C                   EVAL      R = 'MN3 [' +
     C                             %EDITC(E : 'M') + '|' +
     C                             %EDITC(F : 'M') + ']'
     C     R             DSPLY
      * MA: edit code M, *ASTFILL; pairs of values
      * MA1 gives [*1234.50-|******** ]
     C                   EVAL      R = 'MA1 [' +
     C                             %EDITC(A : 'M' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'M' : *ASTFILL) + ']'
     C     R             DSPLY
      * MA2 gives [*****.05 |12345.67 ]
     C                   EVAL      R = 'MA2 [' +
     C                             %EDITC(C : 'M' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'M' : *ASTFILL) + ']'
     C     R             DSPLY
      * MA3 gives [***** |****7-]
     C                   EVAL      R = 'MA3 [' +
     C                             %EDITC(E : 'M' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'M' : *ASTFILL) + ']'
     C     R             DSPLY
      * MC: edit code M, *CURSYM; pairs of values
      * MC1 gives [ $1234.50-|          ]
     C                   EVAL      R = 'MC1 [' +
     C                             %EDITC(A : 'M' : *CURSYM) + '|' +
     C                             %EDITC(B : 'M' : *CURSYM) + ']'
     C     R             DSPLY
      * MC2 gives [     $.05 |$12345.67 ]
     C                   EVAL      R = 'MC2 [' +
     C                             %EDITC(C : 'M' : *CURSYM) + '|' +
     C                             %EDITC(D : 'M' : *CURSYM) + ']'
     C     R             DSPLY
      * MC3 gives [       |    $7-]
     C                   EVAL      R = 'MC3 [' +
     C                             %EDITC(E : 'M' : *CURSYM) + '|' +
     C                             %EDITC(F : 'M' : *CURSYM) + ']'
     C     R             DSPLY
      * ML: edit code M, a currency literal; pairs of values
      * ML1 gives [ £1234.50-|          ]
     C                   EVAL      R = 'ML1 [' +
     C                             %EDITC(A : 'M' : '£') + '|' +
     C                             %EDITC(B : 'M' : '£') + ']'
     C     R             DSPLY
      * ML2 gives [     £.05 |£12345.67 ]
     C                   EVAL      R = 'ML2 [' +
     C                             %EDITC(C : 'M' : '£') + '|' +
     C                             %EDITC(D : 'M' : '£') + ']'
     C     R             DSPLY
      * ML3 gives [       |    £7-]
     C                   EVAL      R = 'ML3 [' +
     C                             %EDITC(E : 'M' : '£') + '|' +
     C                             %EDITC(F : 'M' : '£') + ']'
     C     R             DSPLY
      * NN: edit code N, without a third parameter; pairs of values
      * NN1 gives [ -1,234.50|       .00]
     C                   EVAL      R = 'NN1 [' +
     C                             %EDITC(A : 'N') + '|' +
     C                             %EDITC(B : 'N') + ']'
     C     R             DSPLY
      * NN2 gives [       .05| 12,345.67]
     C                   EVAL      R = 'NN2 [' +
     C                             %EDITC(C : 'N') + '|' +
     C                             %EDITC(D : 'N') + ']'
     C     R             DSPLY
      * NN3 gives [      0|     -7]
     C                   EVAL      R = 'NN3 [' +
     C                             %EDITC(E : 'N') + '|' +
     C                             %EDITC(F : 'N') + ']'
     C     R             DSPLY
      * NA: edit code N, *ASTFILL; pairs of values
      * NA1 gives [*-1,234.50|*******.00]
     C                   EVAL      R = 'NA1 [' +
     C                             %EDITC(A : 'N' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'N' : *ASTFILL) + ']'
     C     R             DSPLY
      * NA2 gives [*******.05|*12,345.67]
     C                   EVAL      R = 'NA2 [' +
     C                             %EDITC(C : 'N' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'N' : *ASTFILL) + ']'
     C     R             DSPLY
      * NA3 gives [******0|*****-7]
     C                   EVAL      R = 'NA3 [' +
     C                             %EDITC(E : 'N' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'N' : *ASTFILL) + ']'
     C     R             DSPLY
      * NC: edit code N, *CURSYM; pairs of values
      * NC1 gives [ -$1,234.50|       $.00]
     C                   EVAL      R = 'NC1 [' +
     C                             %EDITC(A : 'N' : *CURSYM) + '|' +
     C                             %EDITC(B : 'N' : *CURSYM) + ']'
     C     R             DSPLY
      * NC2 gives [       $.05| $12,345.67]
     C                   EVAL      R = 'NC2 [' +
     C                             %EDITC(C : 'N' : *CURSYM) + '|' +
     C                             %EDITC(D : 'N' : *CURSYM) + ']'
     C     R             DSPLY
      * NC3 gives [      $0|     -$7]
     C                   EVAL      R = 'NC3 [' +
     C                             %EDITC(E : 'N' : *CURSYM) + '|' +
     C                             %EDITC(F : 'N' : *CURSYM) + ']'
     C     R             DSPLY
      * NL: edit code N, a currency literal; pairs of values
      * NL1 gives [ -£1,234.50|       £.00]
     C                   EVAL      R = 'NL1 [' +
     C                             %EDITC(A : 'N' : '£') + '|' +
     C                             %EDITC(B : 'N' : '£') + ']'
     C     R             DSPLY
      * NL2 gives [       £.05| £12,345.67]
     C                   EVAL      R = 'NL2 [' +
     C                             %EDITC(C : 'N' : '£') + '|' +
     C                             %EDITC(D : 'N' : '£') + ']'
     C     R             DSPLY
      * NL3 gives [      £0|     -£7]
     C                   EVAL      R = 'NL3 [' +
     C                             %EDITC(E : 'N' : '£') + '|' +
     C                             %EDITC(F : 'N' : '£') + ']'
     C     R             DSPLY
      * ON: edit code O, without a third parameter; pairs of values
      * ON1 gives [ -1,234.50|          ]
     C                   EVAL      R = 'ON1 [' +
     C                             %EDITC(A : 'O') + '|' +
     C                             %EDITC(B : 'O') + ']'
     C     R             DSPLY
      * ON2 gives [       .05| 12,345.67]
     C                   EVAL      R = 'ON2 [' +
     C                             %EDITC(C : 'O') + '|' +
     C                             %EDITC(D : 'O') + ']'
     C     R             DSPLY
      * ON3 gives [       |     -7]
     C                   EVAL      R = 'ON3 [' +
     C                             %EDITC(E : 'O') + '|' +
     C                             %EDITC(F : 'O') + ']'
     C     R             DSPLY
      * OA: edit code O, *ASTFILL; pairs of values
      * OA1 gives [*-1,234.50|**********]
     C                   EVAL      R = 'OA1 [' +
     C                             %EDITC(A : 'O' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'O' : *ASTFILL) + ']'
     C     R             DSPLY
      * OA2 gives [*******.05|*12,345.67]
     C                   EVAL      R = 'OA2 [' +
     C                             %EDITC(C : 'O' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'O' : *ASTFILL) + ']'
     C     R             DSPLY
      * OA3 gives [*******|*****-7]
     C                   EVAL      R = 'OA3 [' +
     C                             %EDITC(E : 'O' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'O' : *ASTFILL) + ']'
     C     R             DSPLY
      * OC: edit code O, *CURSYM; pairs of values
      * OC1 gives [ -$1,234.50|           ]
     C                   EVAL      R = 'OC1 [' +
     C                             %EDITC(A : 'O' : *CURSYM) + '|' +
     C                             %EDITC(B : 'O' : *CURSYM) + ']'
     C     R             DSPLY
      * OC2 gives [       $.05| $12,345.67]
     C                   EVAL      R = 'OC2 [' +
     C                             %EDITC(C : 'O' : *CURSYM) + '|' +
     C                             %EDITC(D : 'O' : *CURSYM) + ']'
     C     R             DSPLY
      * OC3 gives [        |     -$7]
     C                   EVAL      R = 'OC3 [' +
     C                             %EDITC(E : 'O' : *CURSYM) + '|' +
     C                             %EDITC(F : 'O' : *CURSYM) + ']'
     C     R             DSPLY
      * OL: edit code O, a currency literal; pairs of values
      * OL1 gives [ -£1,234.50|           ]
     C                   EVAL      R = 'OL1 [' +
     C                             %EDITC(A : 'O' : '£') + '|' +
     C                             %EDITC(B : 'O' : '£') + ']'
     C     R             DSPLY
      * OL2 gives [       £.05| £12,345.67]
     C                   EVAL      R = 'OL2 [' +
     C                             %EDITC(C : 'O' : '£') + '|' +
     C                             %EDITC(D : 'O' : '£') + ']'
     C     R             DSPLY
      * OL3 gives [        |     -£7]
     C                   EVAL      R = 'OL3 [' +
     C                             %EDITC(E : 'O' : '£') + '|' +
     C                             %EDITC(F : 'O' : '£') + ']'
     C     R             DSPLY
      * PN: edit code P, without a third parameter; pairs of values
      * PN1 gives [ -1234.50|      .00]
     C                   EVAL      R = 'PN1 [' +
     C                             %EDITC(A : 'P') + '|' +
     C                             %EDITC(B : 'P') + ']'
     C     R             DSPLY
      * PN2 gives [      .05| 12345.67]
     C                   EVAL      R = 'PN2 [' +
     C                             %EDITC(C : 'P') + '|' +
     C                             %EDITC(D : 'P') + ']'
     C     R             DSPLY
      * PN3 gives [     0|    -7]
     C                   EVAL      R = 'PN3 [' +
     C                             %EDITC(E : 'P') + '|' +
     C                             %EDITC(F : 'P') + ']'
     C     R             DSPLY
      * PA: edit code P, *ASTFILL; pairs of values
      * PA1 gives [*-1234.50|******.00]
     C                   EVAL      R = 'PA1 [' +
     C                             %EDITC(A : 'P' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'P' : *ASTFILL) + ']'
     C     R             DSPLY
      * PA2 gives [******.05|*12345.67]
     C                   EVAL      R = 'PA2 [' +
     C                             %EDITC(C : 'P' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'P' : *ASTFILL) + ']'
     C     R             DSPLY
      * PA3 gives [*****0|****-7]
     C                   EVAL      R = 'PA3 [' +
     C                             %EDITC(E : 'P' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'P' : *ASTFILL) + ']'
     C     R             DSPLY
      * PC: edit code P, *CURSYM; pairs of values
      * PC1 gives [ -$1234.50|      $.00]
     C                   EVAL      R = 'PC1 [' +
     C                             %EDITC(A : 'P' : *CURSYM) + '|' +
     C                             %EDITC(B : 'P' : *CURSYM) + ']'
     C     R             DSPLY
      * PC2 gives [      $.05| $12345.67]
     C                   EVAL      R = 'PC2 [' +
     C                             %EDITC(C : 'P' : *CURSYM) + '|' +
     C                             %EDITC(D : 'P' : *CURSYM) + ']'
     C     R             DSPLY
      * PC3 gives [     $0|    -$7]
     C                   EVAL      R = 'PC3 [' +
     C                             %EDITC(E : 'P' : *CURSYM) + '|' +
     C                             %EDITC(F : 'P' : *CURSYM) + ']'
     C     R             DSPLY
      * PL: edit code P, a currency literal; pairs of values
      * PL1 gives [ -£1234.50|      £.00]
     C                   EVAL      R = 'PL1 [' +
     C                             %EDITC(A : 'P' : '£') + '|' +
     C                             %EDITC(B : 'P' : '£') + ']'
     C     R             DSPLY
      * PL2 gives [      £.05| £12345.67]
     C                   EVAL      R = 'PL2 [' +
     C                             %EDITC(C : 'P' : '£') + '|' +
     C                             %EDITC(D : 'P' : '£') + ']'
     C     R             DSPLY
      * PL3 gives [     £0|    -£7]
     C                   EVAL      R = 'PL3 [' +
     C                             %EDITC(E : 'P' : '£') + '|' +
     C                             %EDITC(F : 'P' : '£') + ']'
     C     R             DSPLY
      * QN: edit code Q, without a third parameter; pairs of values
      * QN1 gives [ -1234.50|         ]
     C                   EVAL      R = 'QN1 [' +
     C                             %EDITC(A : 'Q') + '|' +
     C                             %EDITC(B : 'Q') + ']'
     C     R             DSPLY
      * QN2 gives [      .05| 12345.67]
     C                   EVAL      R = 'QN2 [' +
     C                             %EDITC(C : 'Q') + '|' +
     C                             %EDITC(D : 'Q') + ']'
     C     R             DSPLY
      * QN3 gives [      |    -7]
     C                   EVAL      R = 'QN3 [' +
     C                             %EDITC(E : 'Q') + '|' +
     C                             %EDITC(F : 'Q') + ']'
     C     R             DSPLY
      * QA: edit code Q, *ASTFILL; pairs of values
      * QA1 gives [*-1234.50|*********]
     C                   EVAL      R = 'QA1 [' +
     C                             %EDITC(A : 'Q' : *ASTFILL) + '|' +
     C                             %EDITC(B : 'Q' : *ASTFILL) + ']'
     C     R             DSPLY
      * QA2 gives [******.05|*12345.67]
     C                   EVAL      R = 'QA2 [' +
     C                             %EDITC(C : 'Q' : *ASTFILL) + '|' +
     C                             %EDITC(D : 'Q' : *ASTFILL) + ']'
     C     R             DSPLY
      * QA3 gives [******|****-7]
     C                   EVAL      R = 'QA3 [' +
     C                             %EDITC(E : 'Q' : *ASTFILL) + '|' +
     C                             %EDITC(F : 'Q' : *ASTFILL) + ']'
     C     R             DSPLY
      * QC: edit code Q, *CURSYM; pairs of values
      * QC1 gives [ -$1234.50|          ]
     C                   EVAL      R = 'QC1 [' +
     C                             %EDITC(A : 'Q' : *CURSYM) + '|' +
     C                             %EDITC(B : 'Q' : *CURSYM) + ']'
     C     R             DSPLY
      * QC2 gives [      $.05| $12345.67]
     C                   EVAL      R = 'QC2 [' +
     C                             %EDITC(C : 'Q' : *CURSYM) + '|' +
     C                             %EDITC(D : 'Q' : *CURSYM) + ']'
     C     R             DSPLY
      * QC3 gives [       |    -$7]
     C                   EVAL      R = 'QC3 [' +
     C                             %EDITC(E : 'Q' : *CURSYM) + '|' +
     C                             %EDITC(F : 'Q' : *CURSYM) + ']'
     C     R             DSPLY
      * QL: edit code Q, a currency literal; pairs of values
      * QL1 gives [ -£1234.50|          ]
     C                   EVAL      R = 'QL1 [' +
     C                             %EDITC(A : 'Q' : '£') + '|' +
     C                             %EDITC(B : 'Q' : '£') + ']'
     C     R             DSPLY
      * QL2 gives [      £.05| £12345.67]
     C                   EVAL      R = 'QL2 [' +
     C                             %EDITC(C : 'Q' : '£') + '|' +
     C                             %EDITC(D : 'Q' : '£') + ']'
     C     R             DSPLY
      * QL3 gives [       |    -£7]
     C                   EVAL      R = 'QL3 [' +
     C                             %EDITC(E : 'Q' : '£') + '|' +
     C                             %EDITC(F : 'Q' : '£') + ']'
     C     R             DSPLY
     C                   SETON                                        LR
