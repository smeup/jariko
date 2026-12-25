      * %LOOKUP of a string in an array, natively, as jariko does it.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments). RPG
      * notes: fixed format, D = declarations (3 DIM(6) = array of six
      * 3-character elements; VARYING = only its current characters),
      * C = code. %LOOKUP(V : ARR : S : N) = index of the first element of
      * ARR equal to V, from element S, among N elements; 0 when none is.
      * Trailing blanks do not count: 'AB' equals 'AB '. EVAL = assignment,
      * %CHAR = number as text, + of strings joins them, FOR = loop, IF =
      * condition, DSPLY = displayed output (what the test checks), SETON
      * LR = end of program.
     DARR              S              3    DIM(6)
     DI                S              5  0
     DK                S              5  0
     DV                S              5    VARYING
     DR                S             40    VARYING
     C                   EVAL      ARR(1) = 'AB'
     C                   EVAL      ARR(2) = 'cd'
     C                   EVAL      ARR(3) = 'AB'
     C                   EVAL      ARR(4) = 'X'
     C                   EVAL      ARR(5) = ''
     C                   EVAL      ARR(6) = 'Q'
      * ARR is AB, cd, AB, X, blanks, Q
      * AB: 1; AB from the 2nd: 3; AB in the 2nd and 3rd only: 3;
      * cd from the 3rd: 0; CD (other case): 0; X in 2 from the 5th: 0;
      * Q from the 9th (beyond the array): 0; Q among 0 elements: 0
     C                   EVAL      R=%CHAR(%LOOKUP('AB':ARR))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('AB':ARR:2))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('AB':ARR:2:2))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('cd':ARR:3))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('CD':ARR))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('X':ARR:5:2))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('Q':ARR:9))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('Q':ARR:1:0))
     C     R             DSPLY
      * Trailing blanks: 'X  ' and 'X' both find the 4th; a blank value
      * finds the 5th (all blanks); a varying 'AB ' finds the 1st: 4 4 5 1
     C                   EVAL      V = 'AB '
     C                   EVAL      R=%CHAR(%LOOKUP('X  ':ARR))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP('X':ARR))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP(' ':ARR))
     C                   EVAL      R=R+' '+%CHAR(%LOOKUP(V:ARR))
     C     R             DSPLY
      * In a loop and a condition, as in MUTE10_08A: Q is the 6th, three
      * times; a start from a variable (K) runs on the old runtime: 6-6-6-3
     C                   EVAL      R = ''
     C                   FOR       K = 1 TO 3
     C                   EVAL      I = %LOOKUP('Q' : ARR : 1)
     C                   IF        %LOOKUP('Q' : ARR) = 6
     C                   EVAL      R = R + %CHAR(I) + '-'
     C                   ENDIF
     C                   ENDFOR
     C                   EVAL      K = 2
     C                   EVAL      R = R + %CHAR(%LOOKUP('AB' : ARR : K))
     C     R             DSPLY
     C                   SETON                                        LR
