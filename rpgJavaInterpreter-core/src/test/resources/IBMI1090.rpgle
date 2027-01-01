      * jariko #1090: %UPPER and %LOWER: Latin-1 letters, start and length,
      * and the status of a wrong start or length. Every line run on IBM i
      * (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1090Test
      * RPG notes: fixed format; D lines declare, C lines are code.
      * %UPPER(string : start : length) converts only the characters from
      * start, for length, and returns the whole string. 100 is the status of
      * a wrong start or length. DSPLY is the output the test asserts on,
      * SETON LR ends the program.
     D R               S             52    VARYING
     D V               S             30    VARYING
     D C10             S             10
     D V9              S             10    VARYING
     D I               S              3P 0
     D J               S              3P 0
      * Common data: C10 = 'abcde' (blank padded), V9 = 'aBc'
     C                   EVAL      C10 = 'abcde'
     C                   EVAL      V9 = 'aBc'
      * U1: %UPPER('àèéìòù')
      *   gives [ÀÈÉÌÒÙ/6]
     C                   EVAL      V = %UPPER('àèéìòù')
     C                   EVAL      R = 'U1 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U2: %LOWER('ÀÈÉÌÒÙ')
      *   gives [àèéìòù/6]
     C                   EVAL      V = %LOWER('ÀÈÉÌÒÙ')
     C                   EVAL      R = 'U2 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U3: %UPPER('çñäöüâêøå')
      *   gives [ÇÑÄÖÜÂÊØÅ/9]
     C                   EVAL      V = %UPPER('çñäöüâêøå')
     C                   EVAL      R = 'U3 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U4: %LOWER('ÇÑÄÖÜÂÊØÅ')
      *   gives [çñäöüâêøå/9]
     C                   EVAL      V = %LOWER('ÇÑÄÖÜÂÊØÅ')
     C                   EVAL      R = 'U4 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U5: %UPPER('ßÿ§°1-_')
      *   gives [ßÿ§°1-_/7]
     C                   EVAL      V = %UPPER('ßÿ§°1-_')
     C                   EVAL      R = 'U5 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U6: %UPPER('abcdef' : 3)
      *   gives [abCDEF/6]
     C                   EVAL      V = %UPPER('abcdef' : 3)
     C                   EVAL      R = 'U6 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U7: %UPPER('abcdef' : 3 : 2)
      *   gives [abCDef/6]
     C                   EVAL      V = %UPPER('abcdef' : 3 : 2)
     C                   EVAL      R = 'U7 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U8: %LOWER('ABCDEF' : 3 : 2)
      *   gives [ABcdEF/6]
     C                   EVAL      V = %LOWER('ABCDEF' : 3 : 2)
     C                   EVAL      R = 'U8 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * U9: %UPPER(C10)
      *   gives [ABCDE     /10]
     C                   EVAL      V = %UPPER(C10)
     C                   EVAL      R = 'U9 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * UA: %UPPER(C10 : 4)
      *   gives [abcDE     /10]
     C                   EVAL      V = %UPPER(C10 : 4)
     C                   EVAL      R = 'UA [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * UB: %UPPER(V9)
      *   gives [ABC/3]
     C                   EVAL      V = %UPPER(V9)
     C                   EVAL      R = 'UB [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * UC: %UPPER(%TRIM(C10) + 'xy')
      *   gives [ABCDEXY/7]
     C                   EVAL      V = %UPPER(%TRIM(C10) + 'xy')
     C                   EVAL      R = 'UC [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * UD: %UPPER(%LOWER('aBcD' : 2) : 3)
      *   gives [abCD/4]
     C                   EVAL      V = %UPPER(%LOWER('aBcD' : 2) : 3)
     C                   EVAL      R = 'UD [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * UE: %UPPER(C10) = 'ABCDE'
      *   gives yes
     C                   EVAL      R = 'UE no'
     C                   IF        %UPPER(C10) = 'ABCDE'
     C                   EVAL      R = 'UE yes'
     C                   ENDIF
     C     R             DSPLY
      * UF: %UPPER(C10) + %LOWER('XY') + ']'
      *   gives [ABCDE     xy]
     C                   EVAL      R = 'UF [' + %UPPER(C10) + %LOWER('XY') + ']'
     C     R             DSPLY
      * L1: %UPPER('àáâãäåæçèéêëìíîï')
      *   gives [ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏ/16]
     C                   EVAL      V = %UPPER('àáâãäåæçèéêëìíîï')
     C                   EVAL      R = 'L1 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * L2: %UPPER('ðñòóôõöøùúûüýþÿµ')
      *   gives [ÐÑÒÓÔÕÖØÙÚÛÜÝÞÿµ/16]
     C                   EVAL      V = %UPPER('ðñòóôõöøùúûüýþÿµ')
     C                   EVAL      R = 'L2 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * L3: %LOWER('ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏ')
      *   gives [àáâãäåæçèéêëìíîï/16]
     C                   EVAL      V = %LOWER('ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏ')
     C                   EVAL      R = 'L3 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * L4: %LOWER('ÐÑÒÓÔÕÖØÙÚÛÜÝÞ×÷')
      *   gives [ðñòóôõöøùúûüýþ×÷/16]
     C                   EVAL      V = %LOWER('ÐÑÒÓÔÕÖØÙÚÛÜÝÞ×÷')
     C                   EVAL      R = 'L4 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * E1: %UPPER('abcdef' : I)
      *   with EVAL      I = 0 gives 00100
     C                   EVAL      I = 0
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I)
     C                   EVAL      R = 'E1 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E1 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E1 other'
     C                   ENDMON
     C     R             DSPLY
      * E2: %UPPER('abcdef' : I)
      *   with EVAL      I = -1 gives 00100
     C                   EVAL      I = -1
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I)
     C                   EVAL      R = 'E2 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E2 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E2 other'
     C                   ENDMON
     C     R             DSPLY
      * E3: %UPPER('abcdef' : I)
      *   with EVAL      I = 6 gives [abcdeF]
     C                   EVAL      I = 6
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I)
     C                   EVAL      R = 'E3 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E3 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E3 other'
     C                   ENDMON
     C     R             DSPLY
      * E4: %UPPER('abcdef' : I)
      *   with EVAL      I = 7 gives 00100
     C                   EVAL      I = 7
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I)
     C                   EVAL      R = 'E4 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E4 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E4 other'
     C                   ENDMON
     C     R             DSPLY
      * E5: %UPPER('abcdef' : I : J)
      *   with EVAL      I = 3, EVAL      J = 0 gives [abcdef]
     C                   EVAL      I = 3
     C                   EVAL      J = 0
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I : J)
     C                   EVAL      R = 'E5 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E5 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E5 other'
     C                   ENDMON
     C     R             DSPLY
      * E6: %UPPER('abcdef' : I : J)
      *   with EVAL      I = 3, EVAL      J = 4 gives [abCDEF]
     C                   EVAL      I = 3
     C                   EVAL      J = 4
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I : J)
     C                   EVAL      R = 'E6 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E6 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E6 other'
     C                   ENDMON
     C     R             DSPLY
      * E7: %UPPER('abcdef' : I : J)
      *   with EVAL      I = 3, EVAL      J = 5 gives 00100
     C                   EVAL      I = 3
     C                   EVAL      J = 5
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I : J)
     C                   EVAL      R = 'E7 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E7 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E7 other'
     C                   ENDMON
     C     R             DSPLY
      * E8: %UPPER('abcdef' : I : J)
      *   with EVAL      I = 3, EVAL      J = -1 gives 00100
     C                   EVAL      I = 3
     C                   EVAL      J = -1
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I : J)
     C                   EVAL      R = 'E8 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E8 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E8 other'
     C                   ENDMON
     C     R             DSPLY
      * E9: %UPPER('abcdef' : I : J)
      *   with EVAL      I = 7, EVAL      J = 0 gives 00100
     C                   EVAL      I = 7
     C                   EVAL      J = 0
     C                   MONITOR
     C                   EVAL      V = %UPPER('abcdef' : I : J)
     C                   EVAL      R = 'E9 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E9 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E9 other'
     C                   ENDMON
     C     R             DSPLY
      * EA: %UPPER(V9 : I)
      *   with EVAL      I = 1 gives []
     C                   EVAL      V9 = ''
     C                   EVAL      I = 1
     C                   MONITOR
     C                   EVAL      V = %UPPER(V9 : I)
     C                   EVAL      R = 'EA [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'EA 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'EA other'
     C                   ENDMON
     C     R             DSPLY
      * EB: %UPPER(V9 : I : J)
      *   with EVAL      I = 1, EVAL      J = 0 gives []
     C                   EVAL      I = 1
     C                   EVAL      J = 0
     C                   MONITOR
     C                   EVAL      V = %UPPER(V9 : I : J)
     C                   EVAL      R = 'EB [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'EB 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'EB other'
     C                   ENDMON
     C     R             DSPLY
      * UG: %UPPER(V9)
      *   gives [/0]
     C                   EVAL      V = %UPPER(V9)
     C                   EVAL      R = 'UG [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
