      * NATIVE380: fields of a data structure local to a procedure,
      * named without their structure (the structure is not QUALIFIED),
      * read and written by EVAL and in expressions. The procedures run
      * natively; the results are those of the old runtime. Run by
      * NativeRuntimeTest.unqualifiedLocalStructureFields, which expects
      * the same output on both runtimes and no statement on the old one.
      *
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * its fields on the lines below it; S = standalone variable; 5 = 5
      * characters, 3 0 = a number of 3 digits, no decimals; INZ = initial
      * value; OVERLAY(F1:4) = a field over the characters of F1 from the
      * 4th; PR/PI = prototype and interface of a procedure, the lines
      * below them its parameters, VALUE = passed by value), C = code.
      * P ... B and P ... E = start and end of a procedure, RETURN = its
      * value. EVAL = assignment (X += 1 is X = X + 1); %CHAR = a number
      * as text; + joins strings; DSPLY = displayed output (what the test
      * checks); SETON LR = end of the program.
     DF1               S             10    INZ('PROGRAM')
     DLOC              PR            40
     DpN                              3  0 VALUE
     DREC              PR             7  0
     DK                               3  0 VALUE
     DR                S             80    VARYING
     DN                S              7  0
      * LOC, called twice: its structure starts from its INZ at every
      * call (HELLO, 7, LO), then the call changes it. F1 of the
      * program is another variable and stays PROGRAM.
      * Expected: HELLO|7|LO|WORLD|11|LD|.|PROGRAM
      *           HELLO|7|LO|WORLD|12|LD|.|PROGRAM
     C                   EVAL      R = LOC(3) + '|' + F1
     C     R             DSPLY
     C                   EVAL      R = LOC(4) + '|' + F1
     C     R             DSPLY
      * REC(3): each call keeps its own copy of the structure across
      * the call it makes of itself: 3 + 10 * REC(2) ... Expected: 123
     C                   EVAL      N = REC(3)
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * LOC: shows its structure LD, writes F1 (WORLD, so FO = LD) and
      * F2 (7 + pN + 1), shows them again; then *BLANKS into F1 and
      * a comparison of F1 with blanks
     PLOC              B
     DLOC              PI            40
     DpN                              3  0 VALUE
     DLD               DS
     DF1                              5    INZ('HELLO')
     DF2                              3  0 INZ(7)
     DFO                              2    OVERLAY(F1:4)
     DW                S             40    VARYING
     C                   EVAL      W = F1 + '|' + %CHAR(F2) + '|' + FO
     C                   EVAL      F1 = 'WORLD'
     C                   EVAL      F2 = F2 + pN
     C                   EVAL      F2 += 1
     C                   EVAL      W = W + '|' + %TRIM(F1) + '|' + %CHAR(F2)
     C                             + '|' + FO
     C                   EVAL      F1 = *BLANKS
     C                   IF        F1 = ' '
     C                   EVAL      W = W + '|.'
     C                   ENDIF
     C                   RETURN    W
     PLOC              E
      * REC(K): 0 for K = 0 (this RETURN comes first: a call of a
      * procedure being compiled runs natively only after one of its
      * RETURN statements); else RC of its structure LR = K, then
      * RC + 10 * REC(K - 1): RC is read before the call, which
      * cannot change it (each call has its own LR)
     PREC              B
     DREC              PI             7  0
     DK                               3  0 VALUE
     DLR               DS
     DRC                              3  0
     DT                S              7  0
     C                   IF        K = 0
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      RC = K
     C                   EVAL      T = RC + 10 * REC(K - 1)
     C                   RETURN    T
     PREC              E
