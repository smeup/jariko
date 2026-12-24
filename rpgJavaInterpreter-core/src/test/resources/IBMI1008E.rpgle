      * E, F: subfields with INZ in a data structure without INZ start from zero
      * (jariko #994 point 3). G: unsigned values above 32 and 63 bits.
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. QUALIFIED: subfields are written
      * as DS.NAME. DIM = array, INZ = initialised.
     D MSG             S             52    VARYING
     D S1              DS                  QUALIFIED
     D  N                             3I 0 INZ
     D  A                             3I 0 DIM(2) INZ
     D S2              DS                  QUALIFIED
     D  N                             5I 0 INZ
     D  A                             5I 0 DIM(2) INZ
     D S3              DS                  QUALIFIED
     D  N                            10I 0 INZ
     D  A                            10I 0 DIM(2) INZ
     D S4              DS                  QUALIFIED
     D  N                            20I 0 INZ
     D  A                            20I 0 DIM(2) INZ
     D S5              DS                  QUALIFIED
     D  N                             3U 0 INZ
     D  A                             3U 0 DIM(2) INZ
     D S6              DS                  QUALIFIED
     D  N                             5U 0 INZ
     D  A                             5U 0 DIM(2) INZ
     D S7              DS                  QUALIFIED
     D  N                            10U 0 INZ
     D  A                            10U 0 DIM(2) INZ
     D S8              DS                  QUALIFIED
     D  N                            20U 0 INZ
     D  A                            20U 0 DIM(2) INZ
     D S9              DS                  QUALIFIED
     D  N                             4B 0 INZ
     D  A                             4B 0 DIM(2) INZ
     D S10             DS                  QUALIFIED
     D  N                             9B 0 INZ
     D  A                             9B 0 DIM(2) INZ
     D S11             DS                  QUALIFIED
     D  N                             5P 0 INZ
     D  A                             5P 0 DIM(2) INZ
     D S12             DS                  QUALIFIED
     D  N                             5S 0 INZ
     D  A                             5S 0 DIM(2) INZ
     D                 DS
     D UN                            10I 0 INZ
     D UA                             5U 0 DIM(2) INZ
     D UV                            10I 0 DIM(2) INZ(-3)
     D UW                            10U 0 INZ(9)
     D OC              DS                  OCCURS(2)
     D ON                            10I 0 INZ
     D OA                            10I 0 DIM(2) INZ
     D BG              DS                  QUALIFIED INZ
     D  N                            20U 0
     D  A                            20U 0 DIM(2)
     D  T                            10U 0
     C                   EVAL      MSG = 'E01 3I ' + %CHAR(S1.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E01A ' + %CHAR(S1.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S1.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E02 5I ' + %CHAR(S2.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E02A ' + %CHAR(S2.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S2.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E03 10I ' + %CHAR(S3.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E03A ' + %CHAR(S3.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S3.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E04 20I ' + %CHAR(S4.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E04A ' + %CHAR(S4.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S4.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E05 3U ' + %CHAR(S5.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E05A ' + %CHAR(S5.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S5.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E06 5U ' + %CHAR(S6.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E06A ' + %CHAR(S6.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S6.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E07 10U ' + %CHAR(S7.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E07A ' + %CHAR(S7.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S7.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E08 20U ' + %CHAR(S8.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E08A ' + %CHAR(S8.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S8.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E09 4B ' + %CHAR(S9.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E09A ' + %CHAR(S9.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S9.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E10 9B ' + %CHAR(S10.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E10A ' + %CHAR(S10.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S10.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E11 5P ' + %CHAR(S11.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E11A ' + %CHAR(S11.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S11.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E12 5S ' + %CHAR(S12.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'E12A ' + %CHAR(S12.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(S12.A(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'F1 ' + %CHAR(UN) + ' ' + %CHAR(UA(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'F2 ' + %CHAR(UV(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UV(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'F3 ' + %CHAR(UW)
     C     MSG           DSPLY
     C     2             OCCUR     OC
     C                   EVAL      MSG = 'F4 ' + %CHAR(ON) + ' ' + %CHAR(OA(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 2147483647
     C                   EVAL      BG.A(2) = 2147483647
     C                   EVAL      MSG = 'G1 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G1A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 2147483648
     C                   EVAL      BG.A(2) = 2147483648
     C                   EVAL      MSG = 'G2 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G2A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 4294967296
     C                   EVAL      BG.A(2) = 4294967296
     C                   EVAL      MSG = 'G3 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G3A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 9223372036854775807
     C                   EVAL      BG.A(2) = 9223372036854775807
     C                   EVAL      MSG = 'G4 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G4A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 9223372036854775808
     C                   EVAL      BG.A(2) = 9223372036854775808
     C                   EVAL      MSG = 'G5 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G5A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.N = 18446744073709551615
     C                   EVAL      BG.A(2) = 18446744073709551615
     C                   EVAL      MSG = 'G6 ' + %CHAR(BG.N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'G6A ' + %CHAR(BG.A(2))
     C     MSG           DSPLY
     C                   EVAL      BG.T = 4294967295
     C                   EVAL      MSG = 'G7 ' + %CHAR(BG.T)
     C     MSG           DSPLY
     C                   SETON                                        LR
