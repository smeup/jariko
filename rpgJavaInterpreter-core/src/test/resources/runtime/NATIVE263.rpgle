      * NATIVE263: EVAL of *ALL'x' into fields of data structures, a
      * QUALIFIED field, elements of a string array and long strings
      * the old runtime keeps, run by NativeRuntimeTest.evalOfAll-
      * IntoFieldsAndElements (one name), which expects the same
      * output on both runtimes and checks which statements run on
      * the old runtime.
      * *ALL'xy' = the characters xy repeated to fill the whole target
      * (cut at its end); the native runtime hands that value to the
      * old runtime's assignment, which repeats them.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 3 0 = a number of 3
      * digits, none decimal; VARYING = a string whose length changes;
      * DIM(3) = an array of 3 elements; DS = data structure, fields by
      * from-to positions; QUALIFIED = its fields are named DS.FIELD),
      * C = code. EVAL = assignment; + of strings joins them; %CHAR =
      * number as text; %LEN = length; %TRIM = without blanks at both
      * ends; %SUBST(S:P:N) = N characters of S from P; DO = counted
      * loop; DSPLY = displayed output (what the test checks); SETON LR
      * = end. P ... B and P ... E = start and end of a procedure (PR =
      * its prototype, PI = its interface; CALLP = call).
     DDS1              DS
     D A                       1      6
     D N                       7      9  0
     DQD               DS                  QUALIFIED
     D  Q                             4
     DAR               S              4    DIM(3)
     DI                S              3  0
     DK                S              5  0
     DL                S           2000
     DLV               S           1500    VARYING
     DR                S             60    VARYING
     DFL               PR
     DRP               PR
     DNOP              PR
      * In a loop, each target changed first, then filled: A is
      * zzzzzz, N (stored after A) stays 3, QD.Q is -.-., AR(2) is
      * **** and AR(3) xyz1 (AR(1) stays blank):
      * [zzzzzz][3][-.-.][    |****|xyz1]
     C                   EVAL      N = 3
     C                   EVAL      I = 2
     C                   DO        2
     C                   EVAL      A = 'q'
     C                   EVAL      QD.Q = 'w'
     C                   EVAL      AR(I) = 'e'
     C                   EVAL      A = *ALL'z'
     C                   EVAL      QD.Q = *ALL'-.'
     C                   EVAL      AR(I) = *ALL'*'
     C                   EVAL      AR(I + 1) = *ALL'xyz12'
     C                   ENDDO
     C                   EVAL      R = '[' + A + '][' + %CHAR(N) + '][' +
     C                             QD.Q + '][' + AR(1) + '|' + AR(2) +
     C                             '|' + AR(3) + ']'
     C     R             DSPLY
      * Long strings: the statement with %TRIM(L), in the loop, is kept
      * on the old runtime by the test, so L and LV stay there; filled
      * with ab (2000 characters) and xy (the varying LV gets its 1500):
      * ababa babab 3500 xyxy
     C                   DO        2
     C                   EVAL      L = 'q'
     C                   EVAL      LV = 'w'
     C                   EVAL      L = *ALL'ab'
     C                   EVAL      LV = *ALL'xy'
     C                   EVAL      K = %LEN(%TRIM(L)) + %LEN(LV)
     C                   ENDDO
     C                   EVAL      R = %SUBST(L:1:5) + ' ' +
     C                             %SUBST(L:1996:5) + ' ' + %CHAR(K) +
     C                             ' ' + %SUBST(LV:1:4)
     C     R             DSPLY
      * FL, from the main program, fills A with y, QD.Q with # and
      * AR(1) with + (the program's data): yyyyyy #### ++++
     C                   EVAL      A = 'q'
     C                   CALLP     FL()
     C                   EVAL      R = A + ' ' + QD.Q + ' ' + AR(1)
     C     R             DSPLY
      * RP, which has its own A, calls FL: FL still fills the A of the
      * program; R gets RP's own A (loc): loc yyyyyy #### ++++
     C                   EVAL      A = 'q'
     C                   EVAL      QD.Q = 'w'
     C                   EVAL      AR(1) = 'e'
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + A + ' ' + QD.Q + ' ' +
     C                             AR(1)
     C     R             DSPLY
     C                   SETON                                        LR
      * FL: fills A, QD.Q and AR(1) of the program
     PFL               B
     DFL               PI
     C                   EVAL      A = *ALL'y'
     C                   EVAL      QD.Q = *ALL'#'
     C                   EVAL      AR(1) = *ALL'+'
     PFL               E
      * RP: its own A, then FL; R gets RP's A. NOP (by CALLP) does nothing; RP
      * runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DA                S              3    INZ('loc')
     C                   CALLP     FL()
     C                   EVAL      R = A
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
