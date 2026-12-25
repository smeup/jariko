      * NATIVE426: RESET of fields of data structures. Run by
      * NativeRuntimeTest.resetOfFields, which expects the same output
      * on both runtimes and no statement left to the old one. A field
      * gets back its INZ value, or blanks (zero for a number) without
      * one; an array field gets the INZ value in each element; the
      * fields overlaying it get back their own INZ values too: RESET
      * ARR gives SUB1 'XXX' again in each element of ARR.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * the lines under it its fields; S = standalone variable; DIM =
      * array; INZ = initial value; OVERLAY(ARR:1) = a field stored in
      * the characters of ARR, *NEXT = after the previous one); C =
      * code. RESET X = X back to its initial value; EVAL = assignment;
      * %CHAR = a number as text; X(i) = element i of array X; DSPLY =
      * the output the test asserts on; SETON LR = end of program.
     DDS1              DS
     D F1                             5  0 INZ(7)
     D F2                             5    INZ('abc')
     D F3                             5  0
     D F4                             3
     D FA                             3    DIM(2) INZ('xy')
     D                 DS
     D ARR                            6    DIM(2)
     D  SUB1                          3    OVERLAY(ARR:1) INZ('XXX')
     D  SUB2                          3    OVERLAY(ARR:*NEXT)
     DRES              S             50    VARYING
      * Expected: 7 abc 0[   ] xy xy, then XXX   XXX
     C                   EVAL      F1 = 99
     C                   EVAL      F2 = 'zz'
     C                   EVAL      F3 = 5
     C                   EVAL      F4 = 'qq'
     C                   EVAL      FA(1) = 'a'
     C                   EVAL      FA(2) = 'b'
     C                   EVAL      ARR(1) = 'AAABBB'
     C                   EVAL      ARR(2) = 'CCCDDD'
     C                   RESET                   F1
     C                   RESET                   F2
     C                   RESET                   F3
     C                   RESET                   F4
     C                   RESET                   FA
     C                   RESET                   ARR
     C                   EVAL      RES = %CHAR(F1) + ' ' + %TRIM(F2)
     C                   EVAL      RES = RES + ' ' + %CHAR(F3) + '[' + F4
     C                   EVAL      RES = RES + '] ' + FA(1) + FA(2)
     C     RES           DSPLY
     C                   EVAL      RES = ARR(1) + ARR(2)
     C     RES           DSPLY
     C                   SETON                                        LR
