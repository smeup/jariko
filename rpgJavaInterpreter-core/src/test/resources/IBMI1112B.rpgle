     H CURSYM('£')
      * jariko #1112: *CURSYM is the currency symbol set by CURSYM in the H
      * specification. Every line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1112Test
      * RPG notes: fixed format; the H line sets options of the program, D
      * lines declare, C lines are code. DSPLY is the output the test asserts
      * on, SETON LR ends the program.
     D R               S             60    VARYING
     D A               S              7P 2
     D B               S              7P 2
     D C               S              7P 2
     D D               S              7P 2
     C                   EVAL      A = -1234.5
     C                   EVAL      B = 0
     C                   EVAL      C = 0.05
     C                   EVAL      D = 12345.67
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
      * 1C: edit code 1, *CURSYM; pairs of values
      * 1C1 gives [ £1,234.50|      £.00]
     C                   EVAL      R = '1C1 [' +
     C                             %EDITC(A : '1' : *CURSYM) + '|' +
     C                             %EDITC(B : '1' : *CURSYM) + ']'
     C     R             DSPLY
      * 1C2 gives [      £.05|£12,345.67]
     C                   EVAL      R = '1C2 [' +
     C                             %EDITC(C : '1' : *CURSYM) + '|' +
     C                             %EDITC(D : '1' : *CURSYM) + ']'
     C     R             DSPLY
      * 1L: edit code 1, a currency literal; pairs of values
      * 1L1 gives [ $1,234.50|      $.00]
     C                   EVAL      R = '1L1 [' +
     C                             %EDITC(A : '1' : '$') + '|' +
     C                             %EDITC(B : '1' : '$') + ']'
     C     R             DSPLY
      * 1L2 gives [      $.05|$12,345.67]
     C                   EVAL      R = '1L2 [' +
     C                             %EDITC(C : '1' : '$') + '|' +
     C                             %EDITC(D : '1' : '$') + ']'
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
      * 3C: edit code 3, *CURSYM; pairs of values
      * 3C1 gives [ £1234.50|     £.00]
     C                   EVAL      R = '3C1 [' +
     C                             %EDITC(A : '3' : *CURSYM) + '|' +
     C                             %EDITC(B : '3' : *CURSYM) + ']'
     C     R             DSPLY
      * 3C2 gives [     £.05|£12345.67]
     C                   EVAL      R = '3C2 [' +
     C                             %EDITC(C : '3' : *CURSYM) + '|' +
     C                             %EDITC(D : '3' : *CURSYM) + ']'
     C     R             DSPLY
      * 3L: edit code 3, a currency literal; pairs of values
      * 3L1 gives [ $1234.50|     $.00]
     C                   EVAL      R = '3L1 [' +
     C                             %EDITC(A : '3' : '$') + '|' +
     C                             %EDITC(B : '3' : '$') + ']'
     C     R             DSPLY
      * 3L2 gives [     $.05|$12345.67]
     C                   EVAL      R = '3L2 [' +
     C                             %EDITC(C : '3' : '$') + '|' +
     C                             %EDITC(D : '3' : '$') + ']'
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
      * JC: edit code J, *CURSYM; pairs of values
      * JC1 gives [ £1,234.50-|      £.00 ]
     C                   EVAL      R = 'JC1 [' +
     C                             %EDITC(A : 'J' : *CURSYM) + '|' +
     C                             %EDITC(B : 'J' : *CURSYM) + ']'
     C     R             DSPLY
      * JC2 gives [      £.05 |£12,345.67 ]
     C                   EVAL      R = 'JC2 [' +
     C                             %EDITC(C : 'J' : *CURSYM) + '|' +
     C                             %EDITC(D : 'J' : *CURSYM) + ']'
     C     R             DSPLY
      * JL: edit code J, a currency literal; pairs of values
      * JL1 gives [ $1,234.50-|      $.00 ]
     C                   EVAL      R = 'JL1 [' +
     C                             %EDITC(A : 'J' : '$') + '|' +
     C                             %EDITC(B : 'J' : '$') + ']'
     C     R             DSPLY
      * JL2 gives [      $.05 |$12,345.67 ]
     C                   EVAL      R = 'JL2 [' +
     C                             %EDITC(C : 'J' : '$') + '|' +
     C                             %EDITC(D : 'J' : '$') + ']'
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
      * NC: edit code N, *CURSYM; pairs of values
      * NC1 gives [ -£1,234.50|       £.00]
     C                   EVAL      R = 'NC1 [' +
     C                             %EDITC(A : 'N' : *CURSYM) + '|' +
     C                             %EDITC(B : 'N' : *CURSYM) + ']'
     C     R             DSPLY
      * NC2 gives [       £.05| £12,345.67]
     C                   EVAL      R = 'NC2 [' +
     C                             %EDITC(C : 'N' : *CURSYM) + '|' +
     C                             %EDITC(D : 'N' : *CURSYM) + ']'
     C     R             DSPLY
      * NL: edit code N, a currency literal; pairs of values
      * NL1 gives [ -$1,234.50|       $.00]
     C                   EVAL      R = 'NL1 [' +
     C                             %EDITC(A : 'N' : '$') + '|' +
     C                             %EDITC(B : 'N' : '$') + ']'
     C     R             DSPLY
      * NL2 gives [       $.05| $12,345.67]
     C                   EVAL      R = 'NL2 [' +
     C                             %EDITC(C : 'N' : '$') + '|' +
     C                             %EDITC(D : 'N' : '$') + ']'
     C     R             DSPLY
     C                   SETON                                        LR
