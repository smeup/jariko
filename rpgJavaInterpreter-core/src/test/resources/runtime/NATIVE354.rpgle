      * NATIVE354: called twice by NATIVE353 (see there). Its *INZSR
      * subroutine shows INZ; its main body calls PADD, which adds 1 to its
      * parameter, then ends with RT on (the program stays active).
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, 0 decimals); C = code. *INZSR = the subroutine run
      * at the first call of the program (BEGSR ... ENDSR). P ... B and
      * P ... E = start and end of a procedure (PR = its prototype, PI = its
      * interface, a parameter line below them: by reference). EVAL =
      * assignment; CALLP = call of a procedure; DSPLY = the output the
      * test asserts on; SETON RT = return, the program staying active.
     DN                S              5  0
     DPADD             PR
     DpN                              5  0
     C                   EVAL      N = 1
     C                   CALLP     PADD(N)
     C                   SETON                                        RT
      * *INZSR: INZ shown
     C     *INZSR        BEGSR
     C     'INZ'         DSPLY
     C                   ENDSR
      * PADD: pN + 1
     PPADD             B
     DPADD             PI
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     PPADD             E
