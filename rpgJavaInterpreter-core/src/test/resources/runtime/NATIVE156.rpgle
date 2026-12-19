      * NATIVE156: SUBST in a procedure that runs natively, in a loop:
      * into a fixed-length and a varying local, with and without (P),
      * into a string of the program and into a field of a data
      * structure, with a start and a length from variables. Run by
      * NativeRuntimeTest.substInProcedures, which expects the same
      * output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE44 (N SUBST S:P X = the N characters of S
      * from P, to its end without N, put at the beginning of X, the
      * rest of X kept; SUBST(P) = X gets only them; VARYING = only its
      * current characters) and NATIVE151 (DS = data structure, its
      * fields follow it; PR/PI and P ... B/E = a procedure, its D lines
      * are its local data, VALUE = parameter passed by value, RETURN =
      * its value; DO n K ... ENDDO = loop with K from 1 to n). EVAL =
      * assignment, + of strings joins them; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DS                S              6    INZ('abcdef')
     DG                S              4    INZ('GGGG')
     DADS              DS
     DTXT                             4
     DJ                S              3  0
     DR                S             80    VARYING
     DROT              PR            80    VARYING
     DpN                             10I 0 VALUE
     C                   EVAL      TXT = 'TTTT'
      * Twice, the same output (the locals start again at each call):
      * abXXXX:abcdef:abZZZZZZ;bcXXXX:bcdef:bcZZZZZZ;cdXXXX:cdef:cdZZZZZZ;
     C                   DO        2             J
     C                   EVAL      R = ROT(3)
     C     R             DSPLY
     C                   ENDDO
      * G and TXT of the program, changed by ROT: cGGG|cdeT
     C                   EVAL      R = G + '|' + TXT
     C     R             DSPLY
     C                   SETON                                        LR
      * ROT(n): for K from 1 to n, the characters of S from K: 2 of them
      * over X, all of them into V by SUBST(P), 2 over the 8 Z of W, 1
      * over G and 3 over TXT; X, V and W joined into the result
     PROT              B
     DROT              PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DL                S             10I 0
     DX                S              6    INZ('XXXXXX')
     DV                S             10    VARYING
     DW                S             10    VARYING
     DOUT              S             80    VARYING
     C                   EVAL      L = 2
     C                   DO        pN            K
     C     L             SUBST     S:K           X
     C                   SUBST(P)  S:K           V
     C                   EVAL      W = 'ZZZZZZZZ'
     C     L             SUBST     S:K           W
     C     1             SUBST     S:K           G
     C     3             SUBST     S:K           TXT
     C                   EVAL      OUT = OUT + X + ':' + V + ':' + W + ';'
     C                   ENDDO
     C                   RETURN    OUT
     PROT              E
