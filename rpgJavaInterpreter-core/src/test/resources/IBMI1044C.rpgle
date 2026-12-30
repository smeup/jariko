      * IBMI1044C: MOVE, MOVEL and EVAL of *ZEROS into a character array
      * fill every element with zeros (jariko issue 1044).
      * Run by Ibmi1044Test.zerosIntoCharacterArrays.
      *
      * RPG notes: fixed format; D = declarations (DIM = array, DS =
      * data structure); C = code. A and SA are fixed length, V is
      * varying and keeps the current length of its elements.
      * Expected: K01-K08 <000|000|000>, K09-K11 <00|00|00> (V, moved
      * into with its length 2), K12 <000|000|000>.
     D M               S             52
     D A               S              3    DIM(3)
     D V               S              3    DIM(3) VARYING
     D DS1             DS
     D  SA                            3    DIM(3)
      * K01 MOVE *ZEROS A
     C                   EVAL      A(1) = 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   EVAL      A(3) = 'ab'
     C                   MOVE      *ZEROS        A
     C                   EVAL      M='K01<'+A(1)+'|'+A(2)+'|'+A(3)+'>'
     C     M             DSPLY
      * K02 MOVEL *ZEROS A
     C                   EVAL      A(1) = 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   EVAL      A(3) = 'ab'
     C                   MOVEL     *ZEROS        A
     C                   EVAL      M='K02<'+A(1)+'|'+A(2)+'|'+A(3)+'>'
     C     M             DSPLY
      * K03 MOVEL(P) *ZEROS A
     C                   EVAL      A(1) = 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   EVAL      A(3) = 'ab'
     C                   MOVEL(P)  *ZEROS        A
     C                   EVAL      M='K03<'+A(1)+'|'+A(2)+'|'+A(3)+'>'
     C     M             DSPLY
      * K04 EVAL *ZEROS A
     C                   EVAL      A(1) = 'ab'
     C                   EVAL      A(2) = 'ab'
     C                   EVAL      A(3) = 'ab'
     C                   EVAL      A = *ZEROS
     C                   EVAL      M='K04<'+A(1)+'|'+A(2)+'|'+A(3)+'>'
     C     M             DSPLY
      * K05 MOVE *ZEROS SA
     C                   EVAL      SA(1) = 'ab'
     C                   EVAL      SA(2) = 'ab'
     C                   EVAL      SA(3) = 'ab'
     C                   MOVE      *ZEROS        SA
     C                   EVAL      M='K05<'+SA(1)+'|'+SA(2)+'|'+SA(3)+'>'
     C     M             DSPLY
      * K06 MOVEL *ZEROS SA
     C                   EVAL      SA(1) = 'ab'
     C                   EVAL      SA(2) = 'ab'
     C                   EVAL      SA(3) = 'ab'
     C                   MOVEL     *ZEROS        SA
     C                   EVAL      M='K06<'+SA(1)+'|'+SA(2)+'|'+SA(3)+'>'
     C     M             DSPLY
      * K07 MOVEL(P) *ZEROS SA
     C                   EVAL      SA(1) = 'ab'
     C                   EVAL      SA(2) = 'ab'
     C                   EVAL      SA(3) = 'ab'
     C                   MOVEL(P)  *ZEROS        SA
     C                   EVAL      M='K07<'+SA(1)+'|'+SA(2)+'|'+SA(3)+'>'
     C     M             DSPLY
      * K08 EVAL *ZEROS SA
     C                   EVAL      SA(1) = 'ab'
     C                   EVAL      SA(2) = 'ab'
     C                   EVAL      SA(3) = 'ab'
     C                   EVAL      SA = *ZEROS
     C                   EVAL      M='K08<'+SA(1)+'|'+SA(2)+'|'+SA(3)+'>'
     C     M             DSPLY
      * K09 MOVE *ZEROS V
     C                   EVAL      V(1) = 'ab'
     C                   EVAL      V(2) = 'ab'
     C                   EVAL      V(3) = 'ab'
     C                   MOVE      *ZEROS        V
     C                   EVAL      M='K09<'+V(1)+'|'+V(2)+'|'+V(3)+'>'
     C     M             DSPLY
      * K10 MOVEL *ZEROS V
     C                   EVAL      V(1) = 'ab'
     C                   EVAL      V(2) = 'ab'
     C                   EVAL      V(3) = 'ab'
     C                   MOVEL     *ZEROS        V
     C                   EVAL      M='K10<'+V(1)+'|'+V(2)+'|'+V(3)+'>'
     C     M             DSPLY
      * K11 MOVEL(P) *ZEROS V
     C                   EVAL      V(1) = 'ab'
     C                   EVAL      V(2) = 'ab'
     C                   EVAL      V(3) = 'ab'
     C                   MOVEL(P)  *ZEROS        V
     C                   EVAL      M='K11<'+V(1)+'|'+V(2)+'|'+V(3)+'>'
     C     M             DSPLY
      * K12 EVAL *ZEROS V
     C                   EVAL      V(1) = 'ab'
     C                   EVAL      V(2) = 'ab'
     C                   EVAL      V(3) = 'ab'
     C                   EVAL      V = *ZEROS
     C                   EVAL      M='K12<'+V(1)+'|'+V(2)+'|'+V(3)+'>'
     C     M             DSPLY
     C                   SETON                                        LR
