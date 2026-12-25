      * DSPLY of data the old runtime keeps, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations: U is
      * an unlimited string (type 0), DS1 a data structure with the fields
      * FA (characters) and FN (zoned number); C = code. EVAL = assignment;
      * + of strings joins them; SETON = switch an indicator on; *IN35 =
      * indicator 35, displayed 1 / 0; FOR = loop; DSPLY = displayed output
      * (what the test checks); SETON LR = end of program.
     DU                S               0
     DDS1              DS
     D FA                             4
     D FN                             5S 1
     DK                S              3  0
     DR                S             30    VARYING
     C                   FOR       K = 1 TO 2
      * The unlimited string, and R, set from it by a statement left to
      * the old runtime (a read of U): xy1 and [xy1] on the first pass
     C                   EVAL      U = 'xy' + %CHAR(K)
     C     U             DSPLY
     C                   EVAL      R = '[' + U + ']'
     C     R             DSPLY
      * The whole data structure and a field: ab  00015 and 1.5 on the
      * first pass
     C                   EVAL      FA = 'ab'
     C                   EVAL      FN = K * 1.5
     C     DS1           DSPLY
     C     FN            DSPLY
      * An indicator, on in the first pass only: 1, then 0
     C                   SETOFF                                       35
     C                   IF        K = 1
     C                   SETON                                        35
     C                   ENDIF
     C     *IN35         DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
