      * jariko #994: initialisation of numeric array subfields. Run by Ibmi994Test.
      * DS = data structure (one block of bytes), INZ = initialise it, DIM = array,
      * S/P = zoned/packed numbers, I/U/B = binary numbers. Each line shows the bytes
      * or an element of one DS: A/B/C INZ on the DS, D/E INZ on the subfield,
      * F OCCURS (repeated DS), G/H/I/O character and number views of the same
      * bytes, J/K qualified and LIKEDS, L large packed, N no INZ (stays blank).
     D MSG             S             52    VARYING
     D X               S             30A
     D A               DS                  INZ
     D AZ                             3S 0 DIM(2)
     D B               DS                  INZ
     D BP                             5P 0 DIM(2)
     D C1              DS                  INZ
     D CI                            10I 0 DIM(2)
     D CU                             5U 0 DIM(2)
     D CB                             4B 0 DIM(2)
     D D1              DS
     D DZ                             3S 0 DIM(2) INZ
     D D2              DS
     D DP                             5P 0 DIM(2) INZ
     D E1              DS
     D EZ                             3S 0 DIM(2) INZ(0)
     D E2              DS                  INZ
     D EN                             3S 1 DIM(2) INZ(-1.5)
     D F               DS                  OCCURS(2) INZ
     D FZ                             3S 0 DIM(2)
     D FP                             5P 0 DIM(2)
     D FC                      1      6A
     D G               DS                  INZ
     D GC                             6A
     D GZ                             3S 0 DIM(2) OVERLAY(GC)
     D H               DS                  INZ
     D HT                             3A   DIM(2)
     D HZ                             2S 0 OVERLAY(HT:1)
     D I               DS                  INZ
     D IZ                             3S 0 DIM(2)
     D IC                      1      6A
     D J               DS                  QUALIFIED INZ
     D N                              3S 0 DIM(2)
     D M               DS
     D N                              3S 0 DIM(2)
     D K               DS                  LIKEDS(M) INZ
     D L               DS                  INZ
     D LP                            20P 6 DIM(99)
     D N1              DS
     D NZ                             3S 0 DIM(2)
     D O               DS                  INZ
     D OC                             6A
     D OP                             5P 0 DIM(2) OVERLAY(OC)
     C                   EVAL      X = A
     C                   EVAL      MSG = 'A [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'B1 [' + %CHAR(BP(1)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'B1 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'B2 [' + %CHAR(BP(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'B2 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'C CI [' + %CHAR(CI(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'C CI error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'C CU [' + %CHAR(CU(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'C CU error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      MSG = 'C CB [' + %CHAR(CB(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'C CB error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      X = D1
     C                   EVAL      MSG = 'D1 [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'D2 [' + %CHAR(DP(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D2 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      X = E1
     C                   EVAL      MSG = 'E1 [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'E2 [' + %CHAR(EN(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E2 error'
     C     MSG           DSPLY
     C                   ENDMON
     C     1             OCCUR     F
     C                   EVAL      MSG = 'F1z [' + FC + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'F1p [' + %CHAR(FP(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'F1p error'
     C     MSG           DSPLY
     C                   ENDMON
     C     2             OCCUR     F
     C                   EVAL      MSG = 'F2z [' + FC + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'F2p [' + %CHAR(FP(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'F2p error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      MSG = 'G [' + GC + ']'
     C     MSG           DSPLY
     C                   EVAL      X = H
     C                   EVAL      MSG = 'H [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   EVAL      X = H
     C                   EVAL      MSG = 'I [' + IC + ']'
     C     MSG           DSPLY
     C                   EVAL      X = J
     C                   EVAL      MSG = 'J [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   EVAL      X = K
     C                   EVAL      MSG = 'K [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'L [' + %CHAR(LP(99)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'L error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   EVAL      X = N1
     C                   EVAL      MSG = 'N [' + %TRIMR(X) + ']'
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      MSG = 'O [' + %CHAR(OP(2)) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'O error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                        LR
