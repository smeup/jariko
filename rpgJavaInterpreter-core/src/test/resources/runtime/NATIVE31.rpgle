      * Procedures with string parameters passed by value and string
      * values: BRACKET takes a fixed-length string, ECHOV a varying one,
      * LABEL a string and a number, and REPEAT calls itself. All run
      * natively. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (10 = 10 characters,
      * padded with blanks; VARYING = only its current characters; n 0 =
      * n digits; PR = prototype of a procedure, PI = its interface, VALUE
      * = parameter passed by value), C = code, P ... B / P ... E = start
      * and end of a procedure. EVAL = assignment, + of strings joins
      * them, FOR = loop, RETURN = the value of the procedure, DSPLY =
      * displayed output (what the test checks), SETON LR = end. A
      * procedure returns its value as it is, its length included: a
      * varying value keeps its trailing blanks when joined on its right
      * (issue #896).
     DI                S             10I 0
     DA                S             10    INZ('AB')
     DLONG             S             15    INZ('ABCDEFGHIJKLMNO')
     DW                S             40
     DV                S             20    VARYING
     DBRACKET          PR            12
     D pS                            10    VALUE
     DECHOV            PR            20    VARYING
     D pS                            20    VARYING VALUE
     DLABEL            PR            20
     D pName                          8    VALUE
     D pN                             3  0 VALUE
     DREPEAT           PR            30    VARYING
     D pS                             5    VALUE
     D pN                             3  0 VALUE
      * AB padded to 10 characters: [AB        ]
     C                   EVAL      W = BRACKET(A)
     C     W             DSPLY
      * 15 characters cut to the 10 of the parameter: [ABCDEFGHIJ]
     C                   EVAL      W = BRACKET(LONG)
     C     W             DSPLY
      * ECHOV returns 'XY  ', varying: joined, its blanks stay: XY  |
     C                   EVAL      W = ECHOV('XY  ') + '|'
     C     W             DSPLY
      * N1, N2 and N3 joined: N1N2N3
     C                   FOR       I = 1 TO 3
     C                   EVAL      V = V + LABEL('N' : I)
     C                   ENDFOR
     C     V             DSPLY
      * ab three times, then the dot of the last call: ababab.
     C                   EVAL      W = REPEAT('ab' : 3)
     C     W             DSPLY
     C                   SETON                                        LR
      * Its parameter between brackets: 12 characters
     PBRACKET          B
     DBRACKET          PI            12
     D pS                            10    VALUE
     C                   RETURN    '[' + pS + ']'
     PBRACKET          E
      * Its parameter as it is: a varying value
     PECHOV            B
     DECHOV            PI            20    VARYING
     D pS                            20    VARYING VALUE
     C                   RETURN    pS
     PECHOV            E
      * The name without blanks, then the number
     PLABEL            B
     DLABEL            PI            20
     D pName                          8    VALUE
     D pN                             3  0 VALUE
     C                   RETURN    %TRIM(pName) + %CHAR(pN)
     PLABEL            E
      * pS pN times, by calling itself pN times; the last call gives .
     PREPEAT           B
     DREPEAT           PI            30    VARYING
     D pS                             5    VALUE
     D pN                             3  0 VALUE
     C                   IF        pN <= 0
     C                   RETURN    '.'
     C                   ENDIF
     C                   RETURN    %TRIM(pS) + REPEAT(pS : pN - 1)
     PREPEAT           E
