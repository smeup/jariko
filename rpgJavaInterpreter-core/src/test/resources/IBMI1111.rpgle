      * jariko #1111: %LEN of an indicator is 1. Every line run on IBM i
      * (V7R5, CCSID 280): L1-L8 give [1], L9, a data structure of four
      * indicators, gives [4]. The %SIZE cases are jariko issue 1185.
      * Run by: evaluation/Ibmi1111Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D IND             S              1N
     D IA              S              1N   DIM(4)
     D DS              DS
     D  F                              N
     D  G                              N   DIM(3)
     D I               S              3P 0 INZ(41)
      * *IN01 must be used in the program to be defined.
     C                   EVAL      *IN01 = *OFF
     C                   EVAL      MSG = 'L1 [' + %CHAR(%LEN(IND)) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L2 [' + %CHAR(%LEN(*IN01)) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L3 [' + %CHAR(%LEN(*IN(41))) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L4 [' + %CHAR(%LEN(*IN(I))) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L5 [' + %CHAR(%LEN(*INLR)) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L6 [' + %CHAR(%LEN(IA(2))) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L7 [' + %CHAR(%LEN(F)) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L8 [' + %CHAR(%LEN(G(2))) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'L9 [' + %CHAR(%LEN(DS)) + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
