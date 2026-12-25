      * NATIVE313: string fields of data structures written in place.
      * The native runtime copies the characters of the value straight
      * into the storage of the structure, cut to the field, with blanks
      * after them, instead of building a string as long as the field.
      * Each block below writes fields and shows them, so that a missing
      * blank, a character too many or too few, or a write at the wrong
      * place changes the output. Run by
      * NativeRuntimeTest.stringFieldsInPlace, which expects the same
      * output on both runtimes and that no statement of the main program
      * runs on the old runtime.
      *
      * RPG notes: see NATIVE309 (fixed format, D = declarations, DS,
      * QUALIFIED, LIKEDS, procedures, DSPLY, SETON LR) and NATIVE312
      * (OVERLAY, VARYING, OCCURS/OCCUR). 6A = 6 characters (an "A"
      * field, which jariko types apart from a field without type); 100 =
      * 100 characters; EVALR = assign right-adjusted; %SUBST(S:p:n) = n
      * characters of S from p; %TRIMR = without trailing blanks; %LEN =
      * length; %EDITC(N:'Z') = N edited as digits without zeros on the
      * left; + joins strings; *BLANK = all blanks.
     DDS1              DS
     D  F1                            8
     D  FO                            4    OVERLAY(F1:3)
     D  FA                            6A
     D  S1                            3
     D  FL                          100
     D  S2                            3
     D  FLA                          80A
     D  S3                            3
     D  FH                         2000
     D  S4                            3
     D  FV                           10    VARYING
     DQDS              DS                  QUALIFIED
     D  S                            10
     D  L                           120
     D  Z                             3
     DQL               DS                  LIKEDS(QDS)
     DOC               DS                  OCCURS(2)
     D  OS                            5
     DPRC              PR             7  0
     DN                S              5  0
     DM                S              7  0
     DS79              S             79
     DR                S             80    VARYING
      * The sentinels S1 to S4 after the fields keep ZZZ: a write past
      * the end of a field would change them.
     C                   EVAL      S1 = 'ZZZ'
     C                   EVAL      S2 = 'ZZZ'
     C                   EVAL      S3 = 'ZZZ'
     C                   EVAL      S4 = 'ZZZ'
      * F1 (8 characters) cut: ABCDEFGH, which FO (characters 3 to 6
      * of F1) sees; then a shorter value completed with blanks, which
      * blanks FO too; then FO written into the middle of F1.
      * Expected: [ABCDEFGH][CDEF] [xy      ][    ] [xyQQ    ]
     C                   EVAL      F1 = 'ABCDEFGHIJ'
     C                   EVAL      R = '[' + F1 + '][' + FO + '] '
     C                   EVAL      F1 = 'xy'
     C                   EVAL      R = R + '[' + F1 + '][' + FO + '] '
     C                   EVAL      FO = 'QQ'
     C                   EVAL      R = R + '[' + F1 + ']'
     C     R             DSPLY
      * FA, an A field of 6: cut, then completed with blanks; EVALR
      * into F1 puts the value at its right end; %EDITC into F1.
      * Expected: [LONGVA][ab    ][      ab][  123   ]
     C                   EVAL      FA = 'LONGVALUE'
     C                   EVAL      R = '[' + FA + ']'
     C                   EVAL      FA = 'ab'
     C                   EVAL      R = R + '[' + FA + ']'
     C                   EVALR     F1 = 'ab'
     C                   EVAL      R = R + '[' + F1 + ']'
     C                   EVAL      N = 123
     C                   EVAL      F1 = %EDITC(N:'Z')
     C                   EVAL      R = R + '[' + F1 + ']'
     C     R             DSPLY
      * FL, 100 characters: a value of 90, then a short one, which must
      * blank the rest of the long one (more than 64 characters: at
      * once), then a value 4 longer than the next one (a few: one by
      * one); EVALR at its end; %EDITC. Shown: the length without
      * trailing blanks and characters of FL.
      * Expected: 1 b 1 d 100 zz 5   123
     C                   EVAL      FL = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa' +
     C                                   'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa' +
     C                                   'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
     C                   EVAL      FL = 'b'
     C                   EVAL      R = %CHAR(%LEN(%TRIMR(FL))) + ' '
     C                   EVAL      R = R + %SUBST(FL:1:1)
     C                   EVAL      FL = 'ccccc'
     C                   EVAL      FL = 'd'
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(%TRIMR(FL))) + ' '
     C                   EVAL      R = R + %SUBST(FL:1:1)
     C                   EVALR     FL = 'zz'
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(%TRIMR(FL))) + ' '
     C                   EVAL      R = R + %SUBST(FL:99:2)
     C                   EVAL      FL = %EDITC(N:'Z')
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(%TRIMR(FL))) + ' '
     C                   EVAL      R = R + %SUBST(FL:1:5)
     C     R             DSPLY
      * FH, 2000 characters (read in blocks of 1024 to find what is
      * not blank): EVALR puts END at its end, then q from the start
      * must blank it; then a single E at the end, in the second
      * block only. FLA, an A field of 80, from 81 characters: cut
      * before the Z, so Y is its last character.
      * Expected: 1 q 1 r 80 X Y
     C                   EVALR     FH = 'END'
     C                   EVAL      FH = 'q'
     C                   EVAL      R = %CHAR(%LEN(%TRIMR(FH))) + ' '
     C                   EVAL      R = R + %SUBST(FH:1:1)
     C                   EVALR     FH = 'E'
     C                   EVAL      FH = 'r'
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(%TRIMR(FH))) + ' '
     C                   EVAL      R = R + %SUBST(FH:1:1)
     C                   EVALR     S79 = 'Y'
     C                   EVAL      FLA = 'X' + S79 + 'Z'
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(%TRIMR(FLA))) + ' '
     C                   EVAL      R = R + %SUBST(FLA:1:1) + ' '
     C                   EVAL      R = R + %SUBST(FLA:80:1)
     C     R             DSPLY
      * The sentinels after the fields, and a VARYING field, which
      * keeps its length (written by the old runtime's code).
      * Expected: ZZZZZZZZZZZZ 3 abc
     C                   EVAL      FV = 'abc'
     C                   EVAL      R = S1 + S2 + S3 + S4 + ' '
     C                   EVAL      R = R + %CHAR(%LEN(FV)) + ' ' + FV
     C     R             DSPLY
      * QDS.S cut and completed; QDS.L (120) long then short; QL, its
      * LIKEDS copy, has storage of its own; QDS.Z after L unchanged.
      * Expected: [abcdefghij][x         ] 2 lo [qq        ] ZZZ
     C                   EVAL      QDS.Z = 'ZZZ'
     C                   EVAL      QDS.S = 'abcdefghijklm'
     C                   EVAL      R = '[' + QDS.S + ']'
     C                   EVAL      QDS.S = 'x'
     C                   EVAL      R = R + '[' + QDS.S + '] '
     C                   EVAL      QDS.L = 'mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm' +
     C                                   'mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm' +
     C                                   'mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm'
     C                   EVAL      QDS.L = 'lo'
     C                   EVAL      R = R + %CHAR(%LEN(%TRIMR(QDS.L))) + ' '
     C                   EVAL      R = R + %SUBST(QDS.L:1:2)
     C                   EVAL      QL.S = 'qq'
     C                   EVAL      R = R + ' [' + QL.S + '] ' + QDS.Z
     C     R             DSPLY
      * OC has 2 occurrences: OS written in each, the first read back;
      * the whole DS1 blanked, then F1 written (as DSPERF01 does);
      * PRC writes F1 of the program and fields of a local structure
      * (see PRC). Expected: [one  ] [new     ][   ] 1205
     C     1             OCCUR     OC
     C                   EVAL      OS = 'one'
     C     2             OCCUR     OC
     C                   EVAL      OS = 'two'
     C     1             OCCUR     OC
     C                   EVAL      R = '[' + OS + '] '
     C                   EVAL      DS1 = *BLANK
     C                   EVAL      F1 = 'new'
     C                   EVAL      R = R + '[' + F1 + '][' + S1 + '] '
     C                   EVAL      M = PRC()
     C                   EVAL      R = R + %CHAR(M)
     C     R             DSPLY
     C                   SETON                                        LR
      * PRC: F1 = proc (of the program: 4 characters without trailing
      * blanks); LOC.LT (70) long, then o (1 character); LOC.T cut to
      * hello (5). Returns 1000 + 1 * 100 + 4 + 5 * 20 + 1 = 1205.
     PPRC              B
     DPRC              PI             7  0
     DLOC              DS                  QUALIFIED
     D  T                             5
     D  LT                           70
     C                   EVAL      F1 = 'proc'
     C                   EVAL      LOC.LT = 'nnnnnnnnnnnnnnnnnnnnnnnnnnnnnn' +
     C                                   'nnnnnnnnnnnnnnnnnnnnnnnnnnnnnn' +
     C                                   'nnnnnnnnnnnnnnnnnnnnnnnnnnnnnn'
     C                   EVAL      LOC.LT = 'o'
     C                   EVAL      LOC.T = 'hello world'
     C                   RETURN    1000 + %LEN(%TRIMR(LOC.LT)) * 100 +
     C                                   %LEN(%TRIMR(F1)) +
     C                                   %LEN(%TRIMR(LOC.T)) * 20 + 1
     PPRC              E
