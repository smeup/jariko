      * jariko #1104: %EDITW, what the edit word does with &, *, $, 0, CR and -
      * Every line run on IBM i (V7R5, CCSID 280)
      * Run by: evaluation/Ibmi1104Test
      * RPG notes: %EDITW(number : edit word) formats a number on the model
      * of the word. In the word a blank takes a digit, the first 0 or *
      * ends zero suppression, & is a blank, CR and - show a negative one.
      * Each case prints its id (edit word letter, value number) and the
      * result in brackets.
     DMSG              S             52    VARYING
     DV                S             40    VARYING
     DP72              S              7P 2
     DP50              S              5P 0
     DZ72              S              7S 2
     DI10              S             10I 0
     DU05              S              5U 0
     DB92              S              9B 2
      * &, * and the sign after the digits
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'   *   &KG')
     C                   EVAL      MSG = 'A6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  *.  ')
     C                   EVAL      MSG = 'B6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  *.  -')
     C                   EVAL      MSG = 'C6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &CR')
     C                   EVAL      MSG = 'D6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  0.  CR')
     C                   EVAL      MSG = 'E6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  0.  &-')
     C                   EVAL      MSG = 'F6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'*  ,   .  ')
     C                   EVAL      MSG = 'G6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  &  0.  ')
     C                   EVAL      MSG = 'H6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  &  *.  ')
     C                   EVAL      MSG = 'I6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'&&  ,  0.  &&-&NET')
     C                   EVAL      MSG = 'J6 [' + V + ']'
     C     MSG           DSPLY
      * A second 0 or * is a constant
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  , * 0.  ')
     C                   EVAL      MSG = 'K6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  , 0 *.  ')
     C                   EVAL      MSG = 'L6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  , * *.  ')
     C                   EVAL      MSG = 'M6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  , 0 0.  ')
     C                   EVAL      MSG = 'N6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  *.  &*CR*')
     C                   EVAL      MSG = 'O6 [' + V + ']'
     C     MSG           DSPLY
      * $: floating, fixed or a constant
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  $*.  ')
     C                   EVAL      MSG = 'P6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  ')
     C                   EVAL      MSG = 'Q6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'$  ,  *.  ')
     C                   EVAL      MSG = 'R6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  *.  $')
     C                   EVAL      MSG = 'S6 [' + V + ']'
     C     MSG           DSPLY
      * Values without decimals
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'   &  ')
     C                   EVAL      MSG = 'T1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'   &  ')
     C                   EVAL      MSG = 'T2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'   &  ')
     C                   EVAL      MSG = 'T3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'   &  ')
     C                   EVAL      MSG = 'T4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'    *')
     C                   EVAL      MSG = 'U1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'    *')
     C                   EVAL      MSG = 'U2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'    *')
     C                   EVAL      MSG = 'U3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'    *')
     C                   EVAL      MSG = 'U4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'*    ')
     C                   EVAL      MSG = 'V1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'*    ')
     C                   EVAL      MSG = 'V2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'*    ')
     C                   EVAL      MSG = 'V3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'*    ')
     C                   EVAL      MSG = 'V4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'    *&-')
     C                   EVAL      MSG = 'W1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'    *&-')
     C                   EVAL      MSG = 'W2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'    *&-')
     C                   EVAL      MSG = 'W3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'    *&-')
     C                   EVAL      MSG = 'W4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'  : *&  ')
     C                   EVAL      MSG = 'X1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'  : *&  ')
     C                   EVAL      MSG = 'X2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'  : *&  ')
     C                   EVAL      MSG = 'X3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'  : *&  ')
     C                   EVAL      MSG = 'X4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'  &  & ')
     C                   EVAL      MSG = 'Y1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'  &  & ')
     C                   EVAL      MSG = 'Y2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'  &  & ')
     C                   EVAL      MSG = 'Y3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'  &  & ')
     C                   EVAL      MSG = 'Y4 [' + V + ']'
     C     MSG           DSPLY
      * Zoned, integer, unsigned and binary fields
     C                   EVAL      Z72 = 0
     C                   EVAL      V = %EDITW(Z72:'   *   &KG')
     C                   EVAL      MSG = 'Z1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      Z72 = -0.07
     C                   EVAL      V = %EDITW(Z72:'   *   &KG')
     C                   EVAL      MSG = 'Z2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      Z72 = 1234.50
     C                   EVAL      V = %EDITW(Z72:'   *   &KG')
     C                   EVAL      MSG = 'Z3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      I10 = 0
     C                   EVAL      V = %EDITW(I10:'   ,   ,  *  &-')
     C                   EVAL      MSG = 'a1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      I10 = -42
     C                   EVAL      V = %EDITW(I10:'   ,   ,  *  &-')
     C                   EVAL      MSG = 'a2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      I10 = 1234567
     C                   EVAL      V = %EDITW(I10:'   ,   ,  *  &-')
     C                   EVAL      MSG = 'a3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      U05 = 0
     C                   EVAL      V = %EDITW(U05:'    *&PZ')
     C                   EVAL      MSG = 'b1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      U05 = 42
     C                   EVAL      V = %EDITW(U05:'    *&PZ')
     C                   EVAL      MSG = 'b2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      B92 = 0
     C                   EVAL      V = %EDITW(B92:'   ,   , * &CR')
     C                   EVAL      MSG = 'c1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      B92 = -1.05
     C                   EVAL      V = %EDITW(B92:'   ,   , * &CR')
     C                   EVAL      MSG = 'c2 [' + V + ']'
     C     MSG           DSPLY
      * No 0 or *: constants after the digits, CR and -
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  ')
     C                   EVAL      MSG = 'd6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  &KG')
     C                   EVAL      MSG = 'e6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  -')
     C                   EVAL      MSG = 'f6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  CR')
     C                   EVAL      MSG = 'g6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  &TOT-&X')
     C                   EVAL      MSG = 'h6 [' + V + ']'
     C     MSG           DSPLY
      * Constants before and between the digits
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'TOT&  ,  0.  ')
     C                   EVAL      MSG = 'i6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'AB&  ,  *.  ')
     C                   EVAL      MSG = 'j6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'     .  CR-')
     C                   EVAL      MSG = 'k6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'  -  -  ')
     C                   EVAL      MSG = 'l1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'  -  -  ')
     C                   EVAL      MSG = 'l2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'  -  -  ')
     C                   EVAL      MSG = 'l3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'  -  -  ')
     C                   EVAL      MSG = 'l4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'  -  0  -')
     C                   EVAL      MSG = 'm1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'  -  0  -')
     C                   EVAL      MSG = 'm2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'  -  0  -')
     C                   EVAL      MSG = 'm3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'  -  0  -')
     C                   EVAL      MSG = 'm4 [' + V + ']'
     C     MSG           DSPLY
      * Floating $ with sign and &
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  -')
     C                   EVAL      MSG = 'n6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  ,  $0.  &CR')
     C                   EVAL      MSG = 'o6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'    $0')
     C                   EVAL      MSG = 'p1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'    $0')
     C                   EVAL      MSG = 'p2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'    $0')
     C                   EVAL      MSG = 'p3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'    $0')
     C                   EVAL      MSG = 'p4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'$0     ')
     C                   EVAL      MSG = 'q1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'$0     ')
     C                   EVAL      MSG = 'q2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'$0     ')
     C                   EVAL      MSG = 'q3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'$0     ')
     C                   EVAL      MSG = 'q4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'   ,$ 0.  ')
     C                   EVAL      MSG = 'r6 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 0.07
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -0.07
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12.34
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = -1234.56
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's5 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P72 = 12345.67
     C                   EVAL      V = %EDITW(P72:'  &  $0.  ')
     C                   EVAL      MSG = 's6 [' + V + ']'
     C     MSG           DSPLY
      * Constants and $ around the zero
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'-&    0')
     C                   EVAL      MSG = 't1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'-&    0')
     C                   EVAL      MSG = 't2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'-&    0')
     C                   EVAL      MSG = 't3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'-&    0')
     C                   EVAL      MSG = 't4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'1&    0')
     C                   EVAL      MSG = 'u1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'1&    0')
     C                   EVAL      MSG = 'u2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'1&    0')
     C                   EVAL      MSG = 'u3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'1&    0')
     C                   EVAL      MSG = 'u4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'   $0 &KG')
     C                   EVAL      MSG = 'v1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'   $0 &KG')
     C                   EVAL      MSG = 'v2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'   $0 &KG')
     C                   EVAL      MSG = 'v3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'   $0 &KG')
     C                   EVAL      MSG = 'v4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'    0$')
     C                   EVAL      MSG = 'w1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'    0$')
     C                   EVAL      MSG = 'w2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'    0$')
     C                   EVAL      MSG = 'w3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'    0$')
     C                   EVAL      MSG = 'w4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:'  $*   ')
     C                   EVAL      MSG = 'x1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:'  $*   ')
     C                   EVAL      MSG = 'x2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:'  $*   ')
     C                   EVAL      MSG = 'x3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:'  $*   ')
     C                   EVAL      MSG = 'x4 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 0
     C                   EVAL      V = %EDITW(P50:' 0 $0  ')
     C                   EVAL      MSG = 'y1 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 123
     C                   EVAL      V = %EDITW(P50:' 0 $0  ')
     C                   EVAL      MSG = 'y2 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = -12
     C                   EVAL      V = %EDITW(P50:' 0 $0  ')
     C                   EVAL      MSG = 'y3 [' + V + ']'
     C     MSG           DSPLY
     C                   EVAL      P50 = 12345
     C                   EVAL      V = %EDITW(P50:' 0 $0  ')
     C                   EVAL      MSG = 'y4 [' + V + ']'
     C     MSG           DSPLY
     C                   SETON                                            LR
