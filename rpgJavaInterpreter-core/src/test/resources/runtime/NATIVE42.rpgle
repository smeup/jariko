      * SCAN, CHECK and CHECKR, natively. Run by NativeRuntimeTest, with
      * the native runtime off and on. The comments give the IBM i output,
      * which the old runtime gives; natively the CHECK of the varying V
      * and the CHECKR without a start differ. RPG notes: fixed format, D =
      * declarations (VARYING = only its current characters), C = code.
      * A:N SCAN B:S P = position in P of A (its first N characters) in B
      * from position S, 0 if none; indicator 50 (columns 75-76) on when
      * found. A CHECK B:S P = position in P of the first character of B,
      * from S, that is not one of the characters of A; CHECKR the same
      * backwards from S to the first; 0 if none. %FOUND = whether the
      * last one found something. SETOFF = indicator off, EXSR/BEGSR =
      * subroutine, EVAL = assignment, %CHAR = number as text, + of strings
      * joins them, DSPLY = displayed output (what the test checks), SETON
      * LR = end of program.
     DS                S             10    INZ('ABCABC 12')
     DV                S              6    VARYING INZ('AAB')
     DP                S              5  0
     DR                S             40    VARYING
      * S is ABCABC 12. Each line shows P, F (found) or - and E (50 on)
      * or -. BC: 2 F E; BC from 3: 5 F E; BCX cut to 2 (BC): 2 F E;
      * XY: 0 - -; '1' from 10 (beyond the 1): 0 - -
     C                   SETOFF                                       50
     C     'BC'          SCAN      S             P                        50
     C                   EXSR      SHOW
     C                   SETOFF                                       50
     C     'BC'          SCAN      S:3           P                        50
     C                   EXSR      SHOW
     C                   SETOFF                                       50
     C     'BCX':2       SCAN      S             P                        50
     C                   EXSR      SHOW
     C                   SETOFF                                       50
     C     'XY'          SCAN      S             P                        50
     C                   EXSR      SHOW
     C                   SETOFF                                       50
     C     '1'           SCAN      S:10          P                        50
     C                   EXSR      SHOW
      * CHECK: the first not in ABC is the blank at 7: 7 F; from 8, all
      * digits: 8 F; with ABC12 and a blank, none: 0 -
     C                   SETOFF                                       50
     C     'ABC'         CHECK     S             P
     C                   EXSR      SHOW
     C     'ABC'         CHECK     S:8           P
     C                   EXSR      SHOW
     C     'ABC 12'      CHECK     S             P
     C                   EXSR      SHOW
      * CHECK of a varying variable looks at its current 3 characters:
      * V is AAB, all in AB and in AB with a blank, so 0 - twice
     C     'AB'          CHECK     V             P
     C                   EXSR      SHOW
     C     'AB '         CHECK     V             P
     C                   EXSR      SHOW
      * CHECKR from 6 back: C at 6 is not in AB: 6 F; from 5 back, the
      * C at 3: 3 F; without a start from the 10th, a blank: 10 F
     C     'AB'          CHECKR    S:6           P
     C                   EXSR      SHOW
     C     'AB'          CHECKR    S:5           P
     C                   EXSR      SHOW
     C     'BC'          CHECKR    S             P
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * Displays P:, F when %FOUND is on (else -), E when 50 is on (else -)
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(P) + ':'
     C                   IF        %FOUND
     C                   EVAL      R = R + 'F'
     C                   ELSE
     C                   EVAL      R = R + '-'
     C                   ENDIF
     C   50              EVAL      R = R + 'E'
     C  N50              EVAL      R = R + '-'
     C     R             DSPLY
     C                   ENDSR
