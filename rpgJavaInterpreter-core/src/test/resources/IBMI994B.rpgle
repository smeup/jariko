      * jariko #994: subfields of an INZ data structure are initialised in the order
      * they are declared. Run by Ibmi994Test. A character subfield declared after a
      * numeric one, over the same bytes, blanks it (P, Q, R, U, Y, Z, IT); declared
      * before, or in a DS without INZ, the zeros stay (V, V2, W1, W2).
     D MSG             S             52    VARYING
     D X               S             30A
     D P               DS                  INZ
     D PZ                      1      3S 0
     D PX                      1      6A
     D Q               DS                  INZ
     D QZ                             3S 0 DIM(2)
     D QX                      2      3A
     D QV                      1      6A
     D R               DS                  INZ
     D RZ                             3S 0 DIM(2)
     D RX                      1      6A
     D S1              DS                  INZ
     D SZ                             3S 0 DIM(2) INZ(5)
     D SX                      1      6A
     D T               DS                  INZ
     D TX                      1      6A   INZ('abcdef')
     D TZ                      1      6S 0 DIM(2)
     D U               DS                  INZ
     D UZ                      1      6S 0 DIM(2)
     D UX                      1      6A
     D UY                      5      6S 0
     D UV                             6A   OVERLAY(UX)
     D V               DS
     D VZ                             3S 0 DIM(2) INZ
     D VX                      1      6A
     D V2              DS
     D WZ                             3S 0 INZ
     D WX                      1      3A
     D W               DS                  OCCURS(2) INZ
     D WC                      1      6A
     D ZZ                      1      6S 0 DIM(2)
     D Y               DS                  INZ
     D YZ                             3S 0 DIM(2)
     D YI                      1      1N
     D YV                      1      6A
     D Z               DS                  INZ
     D ZP                             5P 0 DIM(2)
     D ZX                      1      6A
     D H               DS                  INZ
     D HT                             3A   DIM(2)
     D HZ                             2S 0 OVERLAY(HT:1)
     D HV                      1      6A
     D H2              DS                  INZ
     D GV                      1      6A
     D GT                      1      6A   DIM(2)
     D GZ                             2S 0 OVERLAY(GT:1)
     D L               DS                  INZ
     D LP                            20P 6 DIM(2)
     D LS                             9P 2
     D IT              DS                  INZ
     D IV                            10I 0 DIM(2)
     D IX                      1      8A
     C                   EVAL      MSG = 'P [' + PX + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Q [' + QV + '|' + QX + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'R [' + RX + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U [' + UV + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'V [' + VX + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'V2 [' + WX + ']'
     C     MSG           DSPLY
     C     1             OCCUR     W
     C                   EVAL      MSG = 'W1 [' + WC + ']'
     C     MSG           DSPLY
     C     2             OCCUR     W
     C                   EVAL      MSG = 'W2 [' + WC + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Y [' + YV + ']'
     C     MSG           DSPLY
     C                   IF        ZX = *BLANKS
     C                   EVAL      MSG = 'Z blanks'
     C                   ELSE
     C                   EVAL      MSG = 'Z other'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'La [' + %CHAR(LP(2)) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'Ls [' + %CHAR(LS) + ']'
     C     MSG           DSPLY
     C                   EVAL      MSG = 'IT [' + IX + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
