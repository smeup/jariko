      * EVAL of string expressions into string fields of a data structure,
      * natively. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations; DS = data structure,
      * whose fields share its bytes: FROM and TO are their positions (ALL
      * covers F1 and F2); VARYING = a string with its own current length.
      * C = code. EVAL = assignment (a longer value is cut, a shorter one
      * padded with blanks), %TRIM = without blanks, + of strings joins
      * them, FOR = loop, DSPLY = displayed output (what the test checks),
      * SETON LR = end of program.
     DDS1              DS
     D F1                      1      5
     D F2                      6      8    INZ('xyz')
     D ALL                     1      8
     D VF                             6    VARYING
     DV                S              6    VARYING INZ('Q ')
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * Cut: [ABCDExyz]; padded: [X    xyz]; F2 read and joined:
      * [xyzZ xyz]; a varying value trimmed: [Q    xyz]
     C                   EVAL      F1 = 'ABCDEFG'
     C                   EVAL      R = '[' + ALL + ']'
     C     R             DSPLY
     C                   EVAL      F1 = 'X'
     C                   EVAL      R = '[' + ALL + ']'
     C     R             DSPLY
     C                   EVAL      F1 = F2 + 'Z'
     C                   EVAL      R = '[' + ALL + ']'
     C     R             DSPLY
     C                   EVAL      F1 = %TRIM(V)
     C                   EVAL      R = '[' + ALL + ']'
     C     R             DSPLY
      * A varying field: [HI] then [HI-HO]
     C                   EVAL      VF = 'HI'
     C                   EVAL      R = '[' + VF + ']'
     C     R             DSPLY
     C                   EVAL      VF = VF + '-HO'
     C                   EVAL      R = '[' + VF + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
