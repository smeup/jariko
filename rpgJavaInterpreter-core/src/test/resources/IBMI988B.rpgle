      * Checks MOVE/MOVEL with binary fields that have decimals, and arrays of binary
      * subfields in a data structure (jariko issue 988). Run by Ibmi988Test.
      * "9B 2" is a binary number of 9 digits, 2 of them decimals. DSPLY prints R.
      * fields: 4 digits, all decimals / 2 decimals; a text of 10 characters
     DB44              S              4B 4 INZ(0.1234)
     DB42              S              4B 2 INZ(1.5)
     DCH               S             10
     DR                S             80    VARYING
      * data structure with arrays of 3 elements (INZ sets the numbers to zero)
     DDS1              DS                  INZ
     D SBA                            9B 2 DIM(3)
     D SIA                            9B 0 DIM(3)
     DDS2              DS                  INZ
     D SBB                            9B 2 DIM(3)
     DDS3              DS                  INZ
     D SBD                            9B 2 DIM(3) DESCEND
      * MOVE copies the digits, without the point, right aligned; MOVEL left aligned.
      * A negative number marks its last digit: 2 with the minus sign is the letter K.
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B44           CH
     C                   EVAL      R = 'M1 ' + CH
     C     R             DSPLY
     C                   MOVE      '5678'        B44
     C                   EVAL      R = 'M2 ' + %CHAR(B44)
     C     R             DSPLY
     C                   EVAL      CH = *BLANKS
     C                   MOVEL     B44           CH
     C                   EVAL      R = 'M3 ' + %TRIMR(CH)
     C     R             DSPLY
     C                   MOVEL     '91'          B44
     C                   EVAL      R = 'M4 ' + %CHAR(B44)
     C     R             DSPLY
     C                   EVAL      B44 = *ZERO
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B44           CH
     C                   EVAL      R = 'M5 ' + CH
     C     R             DSPLY
     C                   EVAL      B44 = *HIVAL
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B44           CH
     C                   EVAL      R = 'M6 ' + CH
     C     R             DSPLY
     C                   EVAL      B44 = -0.0012
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B44           CH
     C                   EVAL      R = 'M7 ' + CH
     C     R             DSPLY
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B42           CH
     C                   EVAL      R = 'M8 ' + CH
     C     R             DSPLY
     C                   EVAL      B42 = -7.21
     C                   EVAL      CH = *BLANKS
     C                   MOVE      B42           CH
     C                   EVAL      R = 'M9 ' + CH
     C     R             DSPLY
      * arrays: single elements, then the whole array (assigned, summed, copied, sorted)
     C                   EVAL      SBA(1) = 1.23
     C                   EVAL      SBA(2) = -45.6
     C                   EVAL      R = 'N1 ' + %CHAR(SBA(1))
     C     R             DSPLY
     C                   EVAL      R = 'N2 ' + %CHAR(SBA(2))
     C     R             DSPLY
     C                   EVAL      R = 'N3 ' + %CHAR(SBA(3))
     C     R             DSPLY
     C                   EVAL      SIA(1) = 123
     C                   EVAL      SIA(2) = -45
     C                   EVAL      R = 'N4A ' + %CHAR(SIA(1))
     C     R             DSPLY
     C                   EVAL      R = 'N4B ' + %CHAR(SIA(2))
     C     R             DSPLY
     C                   EVAL      R = 'N5 ' + %CHAR(%XFOOT(SBA))
     C     R             DSPLY
     C                   EVAL      R = 'N6 ' + %CHAR(%XFOOT(SIA))
     C     R             DSPLY
     C                   EVAL      SBB = SBA
     C                   EVAL      R = 'N7A ' + %CHAR(SBB(1))
     C     R             DSPLY
     C                   EVAL      R = 'N7B ' + %CHAR(SBB(2))
     C     R             DSPLY
     C                   SORTA     SBA
     C                   EVAL      R = 'N8A ' + %CHAR(SBA(1))
     C     R             DSPLY
     C                   EVAL      R = 'N8B ' + %CHAR(SBA(3))
     C     R             DSPLY
     C                   EVAL      SBA = 7.5
     C                   EVAL      R = 'N9 ' + %CHAR(SBA(3))
     C     R             DSPLY
     C                   EVAL      SBD(1) = -45.6
     C                   EVAL      SBD(3) = 1.23
     C                   SORTA     SBD
     C                   EVAL      R = 'N10 ' + %CHAR(SBD(1))
     C     R             DSPLY
     C                   EVAL      R = 'N11 ' + %CHAR(SBD(3))
     C     R             DSPLY
     C                   SETON                                        LR
