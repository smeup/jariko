      * CLEAR of fields and of a whole data structure, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations; DS = data structure, whose fields
      * share its bytes: FROM and TO are their positions (ALL covers S1
      * and Z1); S = zoned decimal, P = packed. C = code. CLEAR X = blanks
      * X, or zeroes it when it is a number. EVAL = assignment, %CHAR =
      * number as text, + of strings joins them, EXSR/BEGSR = subroutine
      * call, FOR = loop, DSPLY = displayed output (what the test checks),
      * SETON LR = end of program.
     DDS1              DS
     D S1                      1      4
     D Z1                      5      9S 0
     D P1                     10     13P 2
     D ALL                     1      9
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * At the start all blank (no INZ): [         ] .00; in the second
      * pass the fields set by SHOW: [abcd12345] 77.50
     C                   EXSR      SHOW
      * CLEAR of the string field: [    12345] 77.50
     C                   CLEAR                   S1
     C                   EXSR      SHOW
      * CLEAR of the zoned field: [abcd00000] 77.50
     C                   CLEAR                   Z1
     C                   EXSR      SHOW
      * CLEAR of the packed field: [abcd12345] .00
     C                   CLEAR                   P1
     C                   EXSR      SHOW
      * CLEAR of the whole data structure: [         ] .00 (jariko blanks
      * the zoned field too, where IBM i zeroes numeric subfields)
     C                   CLEAR                   DS1
     C                   EXSR      SHOW
     C                   ENDFOR
     C                   SETON                                        LR
      * SHOW: displays the fields after the CLEAR, then sets them again
     C     SHOW          BEGSR
     C                   EVAL      R = '[' + ALL + '] ' + %CHAR(P1)
     C     R             DSPLY
     C                   EVAL      S1 = 'abcd'
     C                   EVAL      Z1 = 12345
     C                   EVAL      P1 = 77.5
     C                   ENDSR
