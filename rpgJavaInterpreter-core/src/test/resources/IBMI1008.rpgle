      * Write and read back the elements of integer (I) and unsigned (U) array
      * subfields of every size, up to their limits (jariko #1008).
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. QUALIFIED: subfields are written
      * as DS.NAME. DIM = array, INZ = initialised.
     D MSG             S             52    VARYING
     D N               S             20I 0
     D R1              DS                  QUALIFIED INZ
     D  A                             3I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R2              DS                  QUALIFIED INZ
     D  A                             5I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R3              DS                  QUALIFIED INZ
     D  A                            10I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R4              DS                  QUALIFIED INZ
     D  A                            20I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R5              DS                  QUALIFIED INZ
     D  A                             3U 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R6              DS                  QUALIFIED INZ
     D  A                             5U 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R7              DS                  QUALIFIED INZ
     D  A                            10U 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D R8              DS                  QUALIFIED INZ
     D  A                            20U 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     C                   EVAL      R1.A(1) = 7
     C                   EVAL      R1.A(2) = 127
     C                   EVAL      R1.A(3) = -128
     C                   EVAL      MSG = 'A11 ' + %CHAR(R1.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A12 ' + %CHAR(R1.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A13 ' + %CHAR(R1.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A1T ' + R1.TL
     C     MSG           DSPLY
     C                   EVAL      R1.A(1) = -7
     C                   EVAL      MSG = 'A1N ' + %CHAR(R1.A(1))
     C     MSG           DSPLY
     C                   EVAL      R2.A(1) = 7
     C                   EVAL      R2.A(2) = 32767
     C                   EVAL      R2.A(3) = -32768
     C                   EVAL      MSG = 'A21 ' + %CHAR(R2.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A22 ' + %CHAR(R2.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A23 ' + %CHAR(R2.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A2T ' + R2.TL
     C     MSG           DSPLY
     C                   EVAL      R2.A(1) = -7
     C                   EVAL      MSG = 'A2N ' + %CHAR(R2.A(1))
     C     MSG           DSPLY
     C                   EVAL      R3.A(1) = 7
     C                   EVAL      R3.A(2) = 2147483647
     C                   EVAL      R3.A(3) = -2147483648
     C                   EVAL      MSG = 'A31 ' + %CHAR(R3.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A32 ' + %CHAR(R3.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A33 ' + %CHAR(R3.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A3T ' + R3.TL
     C     MSG           DSPLY
     C                   EVAL      R3.A(1) = -7
     C                   EVAL      MSG = 'A3N ' + %CHAR(R3.A(1))
     C     MSG           DSPLY
     C                   EVAL      R4.A(1) = 7
     C                   EVAL      R4.A(2) = 9223372036854775807
     C                   EVAL      R4.A(3) = -9223372036854775808
     C                   EVAL      MSG = 'A41 ' + %CHAR(R4.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A42 ' + %CHAR(R4.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A43 ' + %CHAR(R4.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A4T ' + R4.TL
     C     MSG           DSPLY
     C                   EVAL      R4.A(1) = -7
     C                   EVAL      MSG = 'A4N ' + %CHAR(R4.A(1))
     C     MSG           DSPLY
     C                   EVAL      R5.A(1) = 7
     C                   EVAL      R5.A(2) = 255
     C                   EVAL      R5.A(3) = 0
     C                   EVAL      MSG = 'A51 ' + %CHAR(R5.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A52 ' + %CHAR(R5.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A53 ' + %CHAR(R5.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A5T ' + R5.TL
     C     MSG           DSPLY
     C                   EVAL      R6.A(1) = 7
     C                   EVAL      R6.A(2) = 65535
     C                   EVAL      R6.A(3) = 0
     C                   EVAL      MSG = 'A61 ' + %CHAR(R6.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A62 ' + %CHAR(R6.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A63 ' + %CHAR(R6.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A6T ' + R6.TL
     C     MSG           DSPLY
     C                   EVAL      R7.A(1) = 7
     C                   EVAL      R7.A(2) = 4294967295
     C                   EVAL      R7.A(3) = 0
     C                   EVAL      MSG = 'A71 ' + %CHAR(R7.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A72 ' + %CHAR(R7.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A73 ' + %CHAR(R7.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A7T ' + R7.TL
     C     MSG           DSPLY
     C                   EVAL      R8.A(1) = 7
     C                   EVAL      R8.A(2) = 9223372036854775807
     C                   EVAL      R8.A(3) = 0
     C                   EVAL      MSG = 'A81 ' + %CHAR(R8.A(1))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A82 ' + %CHAR(R8.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A83 ' + %CHAR(R8.A(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'A8T ' + R8.TL
     C     MSG           DSPLY
     C                   SETON                                        LR
