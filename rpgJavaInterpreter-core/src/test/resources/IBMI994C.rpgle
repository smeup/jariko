      * jariko #994: views over later array elements and LIKEDS. Run by Ibmi994Test.
      * A, B: a character subfield over the 2nd element of a numeric array blanks
      * it. K: LIKEDS (same layout as another DS) without INZ stays blank; KI with
      * INZ gets zeros.
     D MSG             S             52    VARYING
     D BASE            S              3S 0
     D A               DS                  INZ
     D AN                             3S 0 DIM(2)
     D AX                      4      6A
     D AV                      1      6A
     D B               DS                  INZ
     D BN                                  LIKE(BASE) DIM(2)
     D BV                      1      6A
     D M               DS
     D  MZ                            3S 0 DIM(2) INZ
     D  MP                            5P 0 DIM(2) INZ
     D K               DS                  LIKEDS(M)
     D KI              DS                  LIKEDS(M) INZ
     D N               DS
     D NZ                             3S 0 DIM(2) INZ
     D NV                      1      6A
     C                   EVAL      MSG = 'A later elem [' + AV + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'B like [' + BV + ']'
     C     MSG           DSPLY
     C                   IF        K = *BLANKS
     C                   EVAL      MSG = 'K likeds blanks'
     C                   ELSE
     C                   EVAL      MSG = 'K likeds other'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'KI likeds inz ' + %CHAR(KI.MP(2))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'N model like [' + NV + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
