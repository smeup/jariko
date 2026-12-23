      * NATIVE401: assignments to fields of data structures and to
      * whole structures the native runtime used to leave to the old
      * runtime. Run by NativeRuntimeTest.structureTargets, which expects
      * the same output on both runtimes (the old runtime's) and no
      * statement left to the old runtime.
      * Covered: `A` fields of a QUALIFIED structure (DS.FIELD), fields
      * of a structure with occurrences (OCCURS, LIKEDS of one), an
      * integer or %ELEM into a string field, a string into a numeric
      * field, a concatenation into a whole structure (one longer than
      * the structure is cut to it: jariko issue 998), a whole
      * structure into an element of an array of strings, %ELEM and
      * *ZEROS into string variables.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields on the lines below; QUALIFIED = fields named DS.FIELD;
      * OCCURS(n) = n copies of the structure, OCCUR picks the current
      * one; LIKEDS = same fields as another structure; S = standalone
      * variable; DIM(n) = array of n elements; OVERLAY = a field over
      * the storage of another; P = packed number, S = zoned number,
      * I = integer; VARYING = string of varying length); C = code.
      * EVAL = assignment; 'A' + B = text A followed by B; %CHAR =
      * number as text; %ELEM = number of elements of an array; %LEN =
      * length of a string; *ZEROS = zeros; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DQ                DS                  QUALIFIED
     D QA                             5A
     D QB                            10I 0
     D QC                             3A
     DFO               DS                  QUALIFIED OCCURS(2)
     D FIRST                         10
     D N                              5  0
     DTQ               DS                  LIKEDS(FO)
     DPD               DS
     D PN                            15P 6
     D ZN                             7S 2
     D PS                             6
     D PV                            10    VARYING
     DWD               DS            12
     D WA                             2    DIM(3) OVERLAY(WD:3)
     DSD               DS
     D SA                             3    INZ('abc')
     D SB                             2    INZ('de')
     DR                S             80    VARYING
     DI                S              5  0 INZ(42)
     DARR              S             12    DIM(3)
     DSHORT            S              3    DIM(2)
     DFX               S              6
     DVX               S             10    VARYING
      * `A` fields of Q, written by DS.FIELD: cut to 5 and completed
      * with blanks to 3. Expected: [BBBBB][D  ]
     C                   EVAL      Q.QA = 'BBBBBBB'
     C                   EVAL      Q.QC = 'D'
     C                   EVAL      R = '[' + Q.QA + '][' + Q.QC + ']'
     C     R             DSPLY
      * Each occurrence of FO gets its own fields; FO.N of the second
      * one starts blank (0). Expected: one       11two       22
     C     1             OCCUR     FO
     C                   EVAL      FO.FIRST = 'one'
     C                   EVAL      FO.N = 11
     C     2             OCCUR     FO
     C                   EVAL      FO.FIRST = 'two'
     C                   EVAL      FO.N = FO.N + 22
     C     1             OCCUR     FO
     C                   EVAL      R = FO.FIRST + %CHAR(FO.N)
     C     2             OCCUR     FO
     C                   EVAL      R = R + FO.FIRST + %CHAR(FO.N)
     C     R             DSPLY
      * TQ has the occurrences of FO, but storage of its own.
      * Expected: tt 0 two
     C     2             OCCUR     TQ
     C                   EVAL      TQ.FIRST = 'tt'
     C     1             OCCUR     TQ
     C                   EVAL      TQ.FIRST = 'uu'
     C     2             OCCUR     TQ
     C                   EVAL      R = %TRIM(TQ.FIRST) + ' ' + %CHAR(TQ.N)
     C                             + ' ' + FO.FIRST
     C     R             DSPLY
      * Strings into the numeric fields PN and ZN, integers into the
      * string fields PS and PV (their digits).
      * Expected: 300.000000 12.50 [12    ][3]
     C                   EVAL      PN = '300.000000'
     C                   EVAL      ZN = '12.5'
     C                   EVAL      PS = 12
     C                   EVAL      PV = %ELEM(ARR)
     C                   EVAL      R = %CHAR(PN) + ' ' + %CHAR(ZN) + ' [' + PS
     C                             + '][' + PV + ']'
     C     R             DSPLY
      * 16 characters into the 12 of WD: WD keeps its length, the
      * string is cut (issue 998). Expected: [ABCDEFGHIJKL] EF
     C                   EVAL      WD = 'ABCDEFGH' + 'IJKLMNOP'
     C                   EVAL      R = '[' + WD + '] ' + WA(2)
     C     R             DSPLY
      * A concatenation with %CHAR into WD, completed with blanks.
      * Expected: [N:42        ]
     C                   EVAL      WD = 'N:' + %CHAR(I)
     C                   EVAL      R = '[' + WD + ']'
     C     R             DSPLY
      * Whole structures into string elements: WD as it is, SD (5
      * characters) into a 12-character element and into a 3-character
      * one (cut). Expected: [N:42        ][abcde][abc] 12
     C                   EVAL      ARR(1) = WD
     C                   EVAL      I = 2
     C                   EVAL      ARR(I) = SD
     C                   EVAL      SHORT(2) = SD
     C                   EVAL      R = '[' + ARR(1) + '][' + %TRIMR(ARR(2))
     C                             + '][' + SHORT(2) + '] '
     C                             + %CHAR(%LEN(ARR(2)))
     C     R             DSPLY
      * %ELEM and *ZEROS into string variables: the digits, then zeros
      * over the whole length, the varying VX included.
      * Expected: [2     ][3] [000000][0000000000]
     C                   EVAL      FX = %ELEM(SHORT)
     C                   EVAL      VX = %ELEM(ARR)
     C                   EVAL      R = '[' + FX + '][' + VX + '] '
     C                   EVAL      FX = *ZEROS
     C                   EVAL      VX = *ZEROS
     C                   EVAL      R = R + '[' + FX + '][' + VX + ']'
     C     R             DSPLY
     C                   SETON                                        LR
