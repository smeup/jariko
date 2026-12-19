      * NATIVE291: %SCAN and SCAN on strings that end with blanks.
      * The native runtime knows where the blank tail of a string
      * starts and stops searching there when the searched value has a
      * character that is not a blank; this program checks the
      * matches next to that point. Run by
      * NativeRuntimeTest.scanNearTheBlankTail, which expects the same
      * output on both runtimes and checks that no statement goes to
      * the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 10 = fixed-length string of 10 characters, completed
      * with blanks; 5 0 = number of 5 digits; VARYING = string of
      * varying length); C = code. %SCAN(V:S:N) = one-based position
      * of V in S from position N, 0 when not found; 'V' SCAN S P is
      * the same as an operation; MOVEL 'XY' G = overwrite the first
      * characters of G, keeping the others; EVAL = assignment; %CHAR
      * = number as text; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DF                S             10    INZ('AB')
     DF2               S             10    INZ(' AB')
     DN                S              3    INZ('B')
     DG                S             10
     DP                S              5  0
     DR                S             50    VARYING
      * F is 'AB' and 8 blanks. Expected: 2 (a match that goes into the
      * blanks), 3 (blanks only), 1 (a leading blank), 2 (N is 'B' and
      * 2 blanks), 11 (F + 'C' keeps the blanks of F), 5 (from 5)
     C                   EVAL      R = %CHAR(%SCAN('B ':F)) + ' '
     C                             + %CHAR(%SCAN('  ':F)) + ' '
     C                             + %CHAR(%SCAN(' A':F2)) + ' '
     C                             + %CHAR(%SCAN(N:F)) + ' '
     C                             + %CHAR(%SCAN('C':F + 'C')) + ' '
     C                             + %CHAR(%SCAN(' ':F:5))
      * The SCAN operation: 2
     C     'B '          SCAN      F             P
     C                   EVAL      R = R + ' ' + %CHAR(P)
      * MOVEL keeps the end of the old value: 'XYCDEFG' and 3 blanks.
      * Expected: 7 and 6
     C                   EVAL      G = 'ABCDEFG'
     C                   MOVEL     'XY'          G
     C                   EVAL      R = R + ' ' + %CHAR(%SCAN('G':G)) + ' '
     C                             + %CHAR(%SCAN('FG ':G))
      * A shorter value clears the old one: 'XYZ' and 7 blanks.
      * Expected: 3 and 0
     C                   EVAL      G = 'XYZ'
     C                   EVAL      R = R + ' ' + %CHAR(%SCAN('Z ':G)) + ' '
     C                             + %CHAR(%SCAN('C':G))
     C     R             DSPLY
     C                   SETON                                        LR
