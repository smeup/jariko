      * The procedures RandNext, RandInt and RandDec of
      * performance/PERFPROC01, copied as they are, called with
      * several arguments; the native runtime runs them whole: STATIC
      * data, indicator variables, %DEC, MOVE and MOVEL of numbers,
      * MULT, DIV and Z-ADD on values of more than 18 digits, DOWGT,
      * ** and EVAL(RH). Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same. RPG notes:
      * fixed format, D = declarations (PR = prototype of a procedure,
      * VALUE = parameter passed by value), C = code, P ... B / P ... E =
      * start and end of a procedure. EVAL = assignment, FOR = loop,
      * %CHAR = a number as text, DSPLY = displayed output (what the
      * test checks), SETON LR = end. The procedures use the fixed-form
      * arithmetic opcodes: Z-ADD = assignment, ADD, SUB, MULT, DIV,
      * IFGT/IFEQ/DOWGT = IF and DO WHILE on a comparison of two factors,
      * MOVE/MOVEL = copy of the rightmost/leftmost digits.
     D TsBase          S             26A   INZ('2024-01-15-10.20.30.123456')
     D I               S             10I 0
     D W               S             80
     DRandNext         PR            30P 9
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     DRandInt          PR            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     DRandDec          PR            15P 5
     D pMin                          15P 5 VALUE
     D pMax                          15P 5 VALUE
     D pDec                          10I 0 VALUE
      * First RandDec alone: its call of RandNext is the first one, made
      * from a procedure running natively, whose parameters have the
      * names of those of RandNext but other types
     C                   EVAL      W = %CHAR(RandDec(56 : 73 : 6))
     C     W             DSPLY
      * Each line: I, RandNext(I : 7 * I), RandInt(3 * I : I) and
      * RandDec(I : 50 - I : 6)
     C                   FOR       I = 1 TO 6
     C                   EVAL      W = %CHAR(I) + ' ' +
     C                                 %CHAR(RandNext(I : 7 * I)) + ' ' +
     C                                 %CHAR(RandInt(3 * I : I)) + ' ' +
     C                                 %CHAR(RandDec(I : 50 - I : 6))
     C     W             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * RandNext: a number between pMin and pMax from a sequence kept in
      * its STATIC data and in CLOCK1 and CLOCK2
     PRandNext         B
     DRandNext         PI            30P 9
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     DSeed             S             10I 0 STATIC
     DInit             S              1N   STATIC INZ(*OFF)
     DRan              S             30P 9
     DTs               S               Z
     Ds                S             26
     Dsec              S              2S 0
     Dmsec             S              6S 0
     C                   IF        NOT Init
     C                   EVAL      s = TsBase
     C                   EVAL      sec = %DEC(%SUBST(s : 18 : 2) : 2 : 0)
     C                   EVAL      msec = %DEC(%SUBST(s : 21 : 6) : 6 : 0)
     C                   EVAL      Seed = msec
     C                   EVAL      Seed = Seed + sec * 1000000
     C                   EVAL      Seed = Seed + 1
     C                   EVAL      Init = *ON
     C                   Z-ADD     102030150124  CLOCK            12 0
     C                   MOVEL     CLOCK         NNN060            6 0
     C                   MOVE      CLOCK         MMM060            6 0
     C                   MOVEL     MMM060        CLOCK
     C                   MOVE      NNN060        CLOCK
     C                   Z-ADD     CLOCK         CLOCK1           12 0
     C                   Z-ADD     CLOCK         CLOCK2           12 0
     C                   MOVE      CLOCK         NNN020            2 0
     C     NNN020        MULT      CLOCK         CLOCK1           12 0
     C     NNN020        MULT      CLOCK         CLOCK2           12 0
     C                   ENDIF
     C     pMin          IFGT      pMax
     C                   Z-ADD     pMin          NNN100           10 0
     C                   Z-ADD     pMax          pMin
     C                   Z-ADD     NNN100        pMax
     C                   ENDIF
     C                   Z-ADD     pMax          SUP              10 0
     C                   SUB       pMin          SUP
     C     pMin          IFEQ      pMax
     C                   Z-ADD     pMin          Ran
     C                   ELSE
     C     CLOCK1        MULT      CLOCK2        CLOCK3           22 8
     C     CLOCK3        DOWGT     SUP
     C     CLOCK3        DIV       3.1729        CLOCK3
     C                   ENDDO
     C                   Z-ADD     CLOCK3        Ran
     C                   ADD       pMin          Ran
     C                   Z-ADD     CLOCK2        CLOCK1
     C                   Z-ADD     CLOCK3        CLOCK2
     C                   MULT      NNN020        CLOCK1
     C                   MULT      NNN020        CLOCK2
     C                   ENDIF
     C                   RETURN    Ran
     PRandNext         E
     PRandInt          B
     DRandInt          PI            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     DTmp              S             10I 0
     DNeg              S              1N
     DFattore          S             15P 0
     C                   MOVE      *OFF          Neg
     C                   IF        pMin > pMax
     C                   EVAL      Tmp  = pMin
     C                   EVAL      pMin = pMax
     C                   EVAL      pMax = Tmp
     C                   MOVE      *ON           Neg
     C                   ENDIF
     C                   EVAL      fattore=1
     C                   IF        Neg
     C                   EVAL      fattore=-1
     C                   ENDIF
     C                   RETURN    pMin + %INT(RandNext(pMin:pMax) *
     C                                   (pMax - pMin + 1)) * Fattore
     PRandInt          E
     PRandDec          B
     DRandDec          PI            15P 5
     D pMin                          15P 5 VALUE
     D pMax                          15P 5 VALUE
     D pDec                          10I 0 VALUE
     DVal              S             31P 9
     DFattore          S             15P 0
     DTmp              S             15P 5
     DNeg              S              1N
     C                   MOVE      *OFF          Neg
     C                   IF        pMin > pMax
     C                   EVAL      Tmp  = pMin
     C                   EVAL      pMin = pMax
     C                   EVAL      pMax = Tmp
     C                   MOVE      *ON           Neg
     C                   ENDIF
     C                   EVAL      Val = pmin + RandNext(pMin:pMax) *
     C                                   (pMax - pMin)
     C                   IF        Neg
     C                   EVAL      val*=-1
     C                   ENDIF
     C                   EVAL      Fattore = 10 ** pDec
     C                   EVAL(RH)  Tmp=%DEC(Val * Fattore : 31 : 0) / Fattore
     C                   RETURN    Tmp
     PRandDec          E
