      * NATIVE133: %LOOKUP and %LOOKUPxx in procedures that run natively,
      * on arrays of the program, in loops. Run by
      * NativeRuntimeTest.lookupsInProcedures, which expects the same
      * output on both runtimes (expected values in the comments) and
      * checks that only the EVALs into VAR go to the old runtime (so the
      * procedures run natively: a call of a procedure that does not
      * would).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 0 = number of 5 digits with 0 decimals, 10I 0 =
      * integer, 3 = 3 characters; DIM(n) = array of n elements; ASCEND =
      * the array is kept in ascending order; VARYING = string of varying
      * length; PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value); C = code; P ... B and P ... E = start
      * and end of a procedure, whose D lines are its own (local) data.
      * %LOOKUP(V:A) = index of the first element of A equal to V, 0 when
      * none is; %LOOKUP(V:A:S:N) = the same from element S, among N
      * elements; %LOOKUPGE(V:A) = index of the smallest element of an
      * ASCEND array not below V. DO n K ... ENDDO = loop with K from 1 to
      * n; EVAL = assignment; CALLP = call of a procedure; RETURN = the
      * value of the procedure; %CHAR = number as text; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DNAM              S              3    DIM(4)
     DVAR              S              5    DIM(3) VARYING
     DNUM              S              5  0 DIM(5)
     DASC              S              5  0 DIM(4) ASCEND
     DK                S             10I 0
     DR                S             50    VARYING
     DFINDS            PR            50    VARYING
     DFROM             PR            50    VARYING
     DpS                             10I 0 VALUE
     DNEAR             PR            50    VARYING
      * 1. FINDS looks up each name of NAM, a missing one, the strings of
      * VAR and the numbers of NUM (see below).
      * Expected: 1234-0 213 0 3 5 1
     C                   EVAL      NAM(1) = 'DOG'
     C                   EVAL      NAM(2) = 'CAT'
     C                   EVAL      NAM(3) = 'EMU'
     C                   EVAL      NAM(4) = 'ANT'
     C                   EVAL      VAR(1) = 'BB'
     C                   EVAL      VAR(2) = 'A'
     C                   EVAL      VAR(3) = 'CCC'
     C                   DO        5             K
     C                   EVAL      NUM(K) = K * 7
     C                   ENDDO
     C                   EVAL      R = FINDS()
     C     R             DSPLY
      * 2. FROM(2) looks up CAT from element 2 (found at 2), DOG from
      * element 2 (not found: 0), and 35 among the 2 elements from 3
      * (NUM(3) = 21, NUM(4) = 28: 0) and among 3 (NUM(5) = 35: 5).
      * Expected: 2 0 0 5
     C                   EVAL      R = FROM(2)
     C     R             DSPLY
      * 3. NEAR: %LOOKUPGE in ASC = 10 20 30 40 of 5, 20, 25, 40, 41.
      * Expected: 1,2,3,4,0,
     C                   EVAL      ASC(1) = 10
     C                   EVAL      ASC(2) = 20
     C                   EVAL      ASC(3) = 30
     C                   EVAL      ASC(4) = 40
     C                   EVAL      R = NEAR()
     C     R             DSPLY
     C                   SETON                                        LR
      * FINDS: in a loop, the index in NAM of each name of ALL (DOG, CAT,
      * EMU, ANT: 1234), cut into the local L, then of the missing 'FOX'
      * (0), the index of 'A', 'BB', 'CCC' in VAR (213), of 'ZZ' (0), of
      * 21 in NUM (3), of the local N = 35 (5), of N = 7 (1). (In a
      * procedure the old runtime takes NAM(I) on the right of an EVAL
      * for a procedure call, so the names come from ALL.)
     PFINDS            B
     DFINDS            PI            50    VARYING
     DI                S             10I 0
     DL                S              3
     DALL              S             12    INZ('DOGCATEMUANT')
     DN                S              5  0
     DS                S             50    VARYING
     C                   DO        4             I
     C                   EVAL      L = %SUBST(ALL:I * 3 - 2:3)
     C                   EVAL      S = S + %CHAR(%LOOKUP(L:NAM))
     C                   ENDDO
     C                   EVAL      S = S + '-' + %CHAR(%LOOKUP('FOX':NAM))
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP('A':VAR))
     C                   EVAL      S = S + %CHAR(%LOOKUP('BB':VAR))
     C                   EVAL      S = S + %CHAR(%LOOKUP('CCC':VAR))
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP('ZZ':VAR))
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP(21:NUM))
     C                   EVAL      N = 35
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP(N:NUM))
     C                   EVAL      N = 7
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP(N:NUM))
     C                   RETURN    S
     PFINDS            E
      * FROM(s): searches from element s (a parameter) and with a count
      * held by a local.
     PFROM             B
     DFROM             PI            50    VARYING
     DpS                             10I 0 VALUE
     DC                S             10I 0
     DS                S             50    VARYING
     C                   EVAL      S = %CHAR(%LOOKUP('CAT':NAM:pS))
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP('DOG':NAM:pS))
     C                   EVAL      C = 2
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP(35:NUM:3:C))
     C                   EVAL      C = C + 1
     C                   EVAL      S = S + ' ' + %CHAR(%LOOKUP(35:NUM:3:C))
     C                   RETURN    S
     PFROM             E
      * NEAR: in a loop, %LOOKUPGE of each value of a local array-like
      * sequence held in V.
     PNEAR             B
     DNEAR             PI            50    VARYING
     DI                S             10I 0
     DV                S              5  0
     DS                S             50    VARYING
     C                   DO        5             I
     C                   SELECT
     C                   WHEN      I = 1
     C                   EVAL      V = 5
     C                   WHEN      I = 2
     C                   EVAL      V = 20
     C                   WHEN      I = 3
     C                   EVAL      V = 25
     C                   WHEN      I = 4
     C                   EVAL      V = 40
     C                   OTHER
     C                   EVAL      V = 41
     C                   ENDSL
     C                   EVAL      S = S + %CHAR(%LOOKUPGE(V:ASC)) + ','
     C                   ENDDO
     C                   RETURN    S
     PNEAR             E
