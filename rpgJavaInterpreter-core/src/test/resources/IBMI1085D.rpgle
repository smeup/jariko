      * jariko #1085: (H) into elements, subfields, whole arrays
     D MSG             S             52
     D AP              S              5P 0 DIM(3)
     D AZ              S              5S 1 DIM(3)
     D AI              S             10I 0 DIM(3)
     D AS              S              9P 3 DIM(3)
     D AT              S              9P 3 DIM(3)
     D A2              S              9P 3 DIM(2)
     D V               S              9P 3
     D J               S              5I 0 INZ(2)
     D DS1             DS
     D  FZ                            5S 0
     D  FP                            5P 1
     D  FI                           10I 0
     D  FU                            5U 0
     D  FB                            4B 0
     D  FA                            5S 0 DIM(3)
     D DQ              DS                  QUALIFIED
     D  Z                             5S 0
     D  P                             5P 0
     D  I                             5I 0
     D  S                             9P 3
     D DSO             DS                  OCCURS(2)
     D  OZ                            5S 0
     D  OP                            5P 0
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(2) = 10
     C                   Z-ADD(H)  V             AP(2)
     C                   EVAL      MSG = '001 Z-ADD(H) 2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '001 Z-ADD(H) 2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(J) = 10
     C                   Z-ADD(H)  V             AP(J)
     C                   EVAL      MSG = '002 Z-ADD(H) 2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '002 Z-ADD(H) 2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AZ(J) = 10
     C                   Z-ADD(H)  V             AZ(J)
     C                   EVAL      MSG = '003 Z-ADD(H) 2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '003 Z-ADD(H) 2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AI(J) = 10
     C                   Z-ADD(H)  V             AI(J)
     C                   EVAL      MSG = '004 Z-ADD(H) 2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '004 Z-ADD(H) 2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(2) = 10
     C                   Z-ADD(H)  V             FA(2)
     C                   EVAL      MSG = '005 Z-ADD(H) 2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '005 Z-ADD(H) 2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(J) = 10
     C                   Z-ADD(H)  V             FA(J)
     C                   EVAL      MSG = '006 Z-ADD(H) 2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '006 Z-ADD(H) 2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FZ = 10
     C                   Z-ADD(H)  V             FZ
     C                   EVAL      MSG = '007 Z-ADD(H) 2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '007 Z-ADD(H) 2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FP = 10
     C                   Z-ADD(H)  V             FP
     C                   EVAL      MSG = '008 Z-ADD(H) 2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '008 Z-ADD(H) 2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FI = 10
     C                   Z-ADD(H)  V             FI
     C                   EVAL      MSG = '009 Z-ADD(H) 2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '009 Z-ADD(H) 2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FB = 10
     C                   Z-ADD(H)  V             FB
     C                   EVAL      MSG = '010 Z-ADD(H) 2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '010 Z-ADD(H) 2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.Z = 10
     C                   Z-ADD(H)  V             DQ.Z
     C                   EVAL      MSG = '011 Z-ADD(H) 2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '011 Z-ADD(H) 2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.P = 10
     C                   Z-ADD(H)  V             DQ.P
     C                   EVAL      MSG = '012 Z-ADD(H) 2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '012 Z-ADD(H) 2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.I = 10
     C                   Z-ADD(H)  V             DQ.I
     C                   EVAL      MSG = '013 Z-ADD(H) 2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '013 Z-ADD(H) 2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(2) = 10
     C                   Z-ADD(H)  V             AP(2)
     C                   EVAL      MSG = '014 Z-ADD(H) -2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '014 Z-ADD(H) -2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(J) = 10
     C                   Z-ADD(H)  V             AP(J)
     C                   EVAL      MSG = '015 Z-ADD(H) -2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '015 Z-ADD(H) -2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AZ(J) = 10
     C                   Z-ADD(H)  V             AZ(J)
     C                   EVAL      MSG = '016 Z-ADD(H) -2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '016 Z-ADD(H) -2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AI(J) = 10
     C                   Z-ADD(H)  V             AI(J)
     C                   EVAL      MSG = '017 Z-ADD(H) -2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '017 Z-ADD(H) -2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(2) = 10
     C                   Z-ADD(H)  V             FA(2)
     C                   EVAL      MSG = '018 Z-ADD(H) -2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '018 Z-ADD(H) -2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(J) = 10
     C                   Z-ADD(H)  V             FA(J)
     C                   EVAL      MSG = '019 Z-ADD(H) -2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '019 Z-ADD(H) -2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FZ = 10
     C                   Z-ADD(H)  V             FZ
     C                   EVAL      MSG = '020 Z-ADD(H) -2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '020 Z-ADD(H) -2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FP = 10
     C                   Z-ADD(H)  V             FP
     C                   EVAL      MSG = '021 Z-ADD(H) -2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '021 Z-ADD(H) -2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FI = 10
     C                   Z-ADD(H)  V             FI
     C                   EVAL      MSG = '022 Z-ADD(H) -2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '022 Z-ADD(H) -2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FB = 10
     C                   Z-ADD(H)  V             FB
     C                   EVAL      MSG = '023 Z-ADD(H) -2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '023 Z-ADD(H) -2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.Z = 10
     C                   Z-ADD(H)  V             DQ.Z
     C                   EVAL      MSG = '024 Z-ADD(H) -2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '024 Z-ADD(H) -2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.P = 10
     C                   Z-ADD(H)  V             DQ.P
     C                   EVAL      MSG = '025 Z-ADD(H) -2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '025 Z-ADD(H) -2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.I = 10
     C                   Z-ADD(H)  V             DQ.I
     C                   EVAL      MSG = '026 Z-ADD(H) -2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '026 Z-ADD(H) -2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FU = 10
     C                   Z-ADD(H)  V             FU
     C                   EVAL      MSG = '027 Z-ADD(H) 2.55 FU ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FU)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '027 Z-ADD(H) 2.55 FU *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(2) = 2.5
     C                   EVAL      FZ = 10
     C                   Z-ADD(H)  AS(J)         FZ
     C                   EVAL      MSG = '028 Z-ADD(H) source element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '028 Z-ADD(H) source element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DQ.S = 2.5
     C                   EVAL      FZ = 10
     C                   Z-ADD(H)  DQ.S          FZ
     C                   EVAL      MSG = '029 Z-ADD(H) source DQ.S ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '029 Z-ADD(H) source DQ.S *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP(2) = 0
     C                   Z-ADD(H)  V             AP(2)
     C                   EVAL      MSG = '030 Z-ADD(H) 99999.5 element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '030 Z-ADD(H) 99999.5 element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      FZ = 0
     C                   Z-ADD(H)  V             FZ
     C                   EVAL      MSG = '031 Z-ADD(H) 99999.5 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '031 Z-ADD(H) 99999.5 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C     1             OCCUR     DSO
     C                   EVAL      OZ = 10
     C                   EVAL      OP = 10
     C     2             OCCUR     DSO
     C                   EVAL      OZ = 20
     C                   EVAL      OP = 20
     C                   Z-ADD(H)  V             OZ
     C                   Z-ADD(H)  V             OP
     C                   EVAL      MSG = '032 Z-ADD(H) occurrence 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(OP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '032 Z-ADD(H) occurrence 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(2) = 10
     C                   Z-SUB(H)  V             AP(2)
     C                   EVAL      MSG = '033 Z-SUB(H) 2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '033 Z-SUB(H) 2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(J) = 10
     C                   Z-SUB(H)  V             AP(J)
     C                   EVAL      MSG = '034 Z-SUB(H) 2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '034 Z-SUB(H) 2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AZ(J) = 10
     C                   Z-SUB(H)  V             AZ(J)
     C                   EVAL      MSG = '035 Z-SUB(H) 2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '035 Z-SUB(H) 2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AI(J) = 10
     C                   Z-SUB(H)  V             AI(J)
     C                   EVAL      MSG = '036 Z-SUB(H) 2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '036 Z-SUB(H) 2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(2) = 10
     C                   Z-SUB(H)  V             FA(2)
     C                   EVAL      MSG = '037 Z-SUB(H) 2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '037 Z-SUB(H) 2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(J) = 10
     C                   Z-SUB(H)  V             FA(J)
     C                   EVAL      MSG = '038 Z-SUB(H) 2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '038 Z-SUB(H) 2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FZ = 10
     C                   Z-SUB(H)  V             FZ
     C                   EVAL      MSG = '039 Z-SUB(H) 2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '039 Z-SUB(H) 2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FP = 10
     C                   Z-SUB(H)  V             FP
     C                   EVAL      MSG = '040 Z-SUB(H) 2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '040 Z-SUB(H) 2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FI = 10
     C                   Z-SUB(H)  V             FI
     C                   EVAL      MSG = '041 Z-SUB(H) 2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '041 Z-SUB(H) 2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FB = 10
     C                   Z-SUB(H)  V             FB
     C                   EVAL      MSG = '042 Z-SUB(H) 2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '042 Z-SUB(H) 2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.Z = 10
     C                   Z-SUB(H)  V             DQ.Z
     C                   EVAL      MSG = '043 Z-SUB(H) 2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '043 Z-SUB(H) 2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.P = 10
     C                   Z-SUB(H)  V             DQ.P
     C                   EVAL      MSG = '044 Z-SUB(H) 2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '044 Z-SUB(H) 2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.I = 10
     C                   Z-SUB(H)  V             DQ.I
     C                   EVAL      MSG = '045 Z-SUB(H) 2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '045 Z-SUB(H) 2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(2) = 10
     C                   Z-SUB(H)  V             AP(2)
     C                   EVAL      MSG = '046 Z-SUB(H) -2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '046 Z-SUB(H) -2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(J) = 10
     C                   Z-SUB(H)  V             AP(J)
     C                   EVAL      MSG = '047 Z-SUB(H) -2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '047 Z-SUB(H) -2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AZ(J) = 10
     C                   Z-SUB(H)  V             AZ(J)
     C                   EVAL      MSG = '048 Z-SUB(H) -2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '048 Z-SUB(H) -2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AI(J) = 10
     C                   Z-SUB(H)  V             AI(J)
     C                   EVAL      MSG = '049 Z-SUB(H) -2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '049 Z-SUB(H) -2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(2) = 10
     C                   Z-SUB(H)  V             FA(2)
     C                   EVAL      MSG = '050 Z-SUB(H) -2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '050 Z-SUB(H) -2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(J) = 10
     C                   Z-SUB(H)  V             FA(J)
     C                   EVAL      MSG = '051 Z-SUB(H) -2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '051 Z-SUB(H) -2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FZ = 10
     C                   Z-SUB(H)  V             FZ
     C                   EVAL      MSG = '052 Z-SUB(H) -2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '052 Z-SUB(H) -2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FP = 10
     C                   Z-SUB(H)  V             FP
     C                   EVAL      MSG = '053 Z-SUB(H) -2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '053 Z-SUB(H) -2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FI = 10
     C                   Z-SUB(H)  V             FI
     C                   EVAL      MSG = '054 Z-SUB(H) -2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '054 Z-SUB(H) -2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FB = 10
     C                   Z-SUB(H)  V             FB
     C                   EVAL      MSG = '055 Z-SUB(H) -2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '055 Z-SUB(H) -2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.Z = 10
     C                   Z-SUB(H)  V             DQ.Z
     C                   EVAL      MSG = '056 Z-SUB(H) -2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '056 Z-SUB(H) -2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.P = 10
     C                   Z-SUB(H)  V             DQ.P
     C                   EVAL      MSG = '057 Z-SUB(H) -2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '057 Z-SUB(H) -2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.I = 10
     C                   Z-SUB(H)  V             DQ.I
     C                   EVAL      MSG = '058 Z-SUB(H) -2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '058 Z-SUB(H) -2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FU = 10
     C                   Z-SUB(H)  V             FU
     C                   EVAL      MSG = '059 Z-SUB(H) 2.55 FU ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FU)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '059 Z-SUB(H) 2.55 FU *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(2) = 2.5
     C                   EVAL      FZ = 10
     C                   Z-SUB(H)  AS(J)         FZ
     C                   EVAL      MSG = '060 Z-SUB(H) source element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '060 Z-SUB(H) source element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DQ.S = 2.5
     C                   EVAL      FZ = 10
     C                   Z-SUB(H)  DQ.S          FZ
     C                   EVAL      MSG = '061 Z-SUB(H) source DQ.S ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '061 Z-SUB(H) source DQ.S *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP(2) = 0
     C                   Z-SUB(H)  V             AP(2)
     C                   EVAL      MSG = '062 Z-SUB(H) 99999.5 element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '062 Z-SUB(H) 99999.5 element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      FZ = 0
     C                   Z-SUB(H)  V             FZ
     C                   EVAL      MSG = '063 Z-SUB(H) 99999.5 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '063 Z-SUB(H) 99999.5 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C     1             OCCUR     DSO
     C                   EVAL      OZ = 10
     C                   EVAL      OP = 10
     C     2             OCCUR     DSO
     C                   EVAL      OZ = 20
     C                   EVAL      OP = 20
     C                   Z-SUB(H)  V             OZ
     C                   Z-SUB(H)  V             OP
     C                   EVAL      MSG = '064 Z-SUB(H) occurrence 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(OP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '064 Z-SUB(H) occurrence 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(2) = 10
     C                   ADD(H)    V             AP(2)
     C                   EVAL      MSG = '065 ADD(H) 2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '065 ADD(H) 2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(J) = 10
     C                   ADD(H)    V             AP(J)
     C                   EVAL      MSG = '066 ADD(H) 2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '066 ADD(H) 2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AZ(J) = 10
     C                   ADD(H)    V             AZ(J)
     C                   EVAL      MSG = '067 ADD(H) 2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '067 ADD(H) 2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AI(J) = 10
     C                   ADD(H)    V             AI(J)
     C                   EVAL      MSG = '068 ADD(H) 2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '068 ADD(H) 2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(2) = 10
     C                   ADD(H)    V             FA(2)
     C                   EVAL      MSG = '069 ADD(H) 2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '069 ADD(H) 2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(J) = 10
     C                   ADD(H)    V             FA(J)
     C                   EVAL      MSG = '070 ADD(H) 2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '070 ADD(H) 2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FZ = 10
     C                   ADD(H)    V             FZ
     C                   EVAL      MSG = '071 ADD(H) 2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '071 ADD(H) 2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FP = 10
     C                   ADD(H)    V             FP
     C                   EVAL      MSG = '072 ADD(H) 2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '072 ADD(H) 2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FI = 10
     C                   ADD(H)    V             FI
     C                   EVAL      MSG = '073 ADD(H) 2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '073 ADD(H) 2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FB = 10
     C                   ADD(H)    V             FB
     C                   EVAL      MSG = '074 ADD(H) 2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '074 ADD(H) 2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.Z = 10
     C                   ADD(H)    V             DQ.Z
     C                   EVAL      MSG = '075 ADD(H) 2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '075 ADD(H) 2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.P = 10
     C                   ADD(H)    V             DQ.P
     C                   EVAL      MSG = '076 ADD(H) 2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '076 ADD(H) 2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.I = 10
     C                   ADD(H)    V             DQ.I
     C                   EVAL      MSG = '077 ADD(H) 2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '077 ADD(H) 2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(2) = 10
     C                   ADD(H)    V             AP(2)
     C                   EVAL      MSG = '078 ADD(H) -2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '078 ADD(H) -2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(J) = 10
     C                   ADD(H)    V             AP(J)
     C                   EVAL      MSG = '079 ADD(H) -2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '079 ADD(H) -2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AZ(J) = 10
     C                   ADD(H)    V             AZ(J)
     C                   EVAL      MSG = '080 ADD(H) -2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '080 ADD(H) -2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AI(J) = 10
     C                   ADD(H)    V             AI(J)
     C                   EVAL      MSG = '081 ADD(H) -2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '081 ADD(H) -2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(2) = 10
     C                   ADD(H)    V             FA(2)
     C                   EVAL      MSG = '082 ADD(H) -2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '082 ADD(H) -2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(J) = 10
     C                   ADD(H)    V             FA(J)
     C                   EVAL      MSG = '083 ADD(H) -2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '083 ADD(H) -2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FZ = 10
     C                   ADD(H)    V             FZ
     C                   EVAL      MSG = '084 ADD(H) -2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '084 ADD(H) -2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FP = 10
     C                   ADD(H)    V             FP
     C                   EVAL      MSG = '085 ADD(H) -2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '085 ADD(H) -2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FI = 10
     C                   ADD(H)    V             FI
     C                   EVAL      MSG = '086 ADD(H) -2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '086 ADD(H) -2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FB = 10
     C                   ADD(H)    V             FB
     C                   EVAL      MSG = '087 ADD(H) -2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '087 ADD(H) -2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.Z = 10
     C                   ADD(H)    V             DQ.Z
     C                   EVAL      MSG = '088 ADD(H) -2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '088 ADD(H) -2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.P = 10
     C                   ADD(H)    V             DQ.P
     C                   EVAL      MSG = '089 ADD(H) -2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '089 ADD(H) -2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.I = 10
     C                   ADD(H)    V             DQ.I
     C                   EVAL      MSG = '090 ADD(H) -2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '090 ADD(H) -2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FU = 10
     C                   ADD(H)    V             FU
     C                   EVAL      MSG = '091 ADD(H) 2.55 FU ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FU)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '091 ADD(H) 2.55 FU *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(2) = 2.5
     C                   EVAL      FZ = 10
     C                   ADD(H)    AS(J)         FZ
     C                   EVAL      MSG = '092 ADD(H) source element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '092 ADD(H) source element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DQ.S = 2.5
     C                   EVAL      FZ = 10
     C                   ADD(H)    DQ.S          FZ
     C                   EVAL      MSG = '093 ADD(H) source DQ.S ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '093 ADD(H) source DQ.S *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP(2) = 0
     C                   ADD(H)    V             AP(2)
     C                   EVAL      MSG = '094 ADD(H) 99999.5 element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '094 ADD(H) 99999.5 element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      FZ = 0
     C                   ADD(H)    V             FZ
     C                   EVAL      MSG = '095 ADD(H) 99999.5 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '095 ADD(H) 99999.5 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C     1             OCCUR     DSO
     C                   EVAL      OZ = 10
     C                   EVAL      OP = 10
     C     2             OCCUR     DSO
     C                   EVAL      OZ = 20
     C                   EVAL      OP = 20
     C                   ADD(H)    V             OZ
     C                   ADD(H)    V             OP
     C                   EVAL      MSG = '096 ADD(H) occurrence 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(OP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '096 ADD(H) occurrence 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(2) = 10
     C                   SUB(H)    V             AP(2)
     C                   EVAL      MSG = '097 SUB(H) 2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '097 SUB(H) 2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AP(J) = 10
     C                   SUB(H)    V             AP(J)
     C                   EVAL      MSG = '098 SUB(H) 2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '098 SUB(H) 2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AZ(J) = 10
     C                   SUB(H)    V             AZ(J)
     C                   EVAL      MSG = '099 SUB(H) 2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '099 SUB(H) 2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      AI(J) = 10
     C                   SUB(H)    V             AI(J)
     C                   EVAL      MSG = '100 SUB(H) 2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '100 SUB(H) 2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(2) = 10
     C                   SUB(H)    V             FA(2)
     C                   EVAL      MSG = '101 SUB(H) 2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '101 SUB(H) 2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA(J) = 10
     C                   SUB(H)    V             FA(J)
     C                   EVAL      MSG = '102 SUB(H) 2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '102 SUB(H) 2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FZ = 10
     C                   SUB(H)    V             FZ
     C                   EVAL      MSG = '103 SUB(H) 2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '103 SUB(H) 2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FP = 10
     C                   SUB(H)    V             FP
     C                   EVAL      MSG = '104 SUB(H) 2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '104 SUB(H) 2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FI = 10
     C                   SUB(H)    V             FI
     C                   EVAL      MSG = '105 SUB(H) 2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '105 SUB(H) 2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FB = 10
     C                   SUB(H)    V             FB
     C                   EVAL      MSG = '106 SUB(H) 2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '106 SUB(H) 2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.Z = 10
     C                   SUB(H)    V             DQ.Z
     C                   EVAL      MSG = '107 SUB(H) 2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '107 SUB(H) 2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.P = 10
     C                   SUB(H)    V             DQ.P
     C                   EVAL      MSG = '108 SUB(H) 2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '108 SUB(H) 2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      DQ.I = 10
     C                   SUB(H)    V             DQ.I
     C                   EVAL      MSG = '109 SUB(H) 2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '109 SUB(H) 2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(2) = 10
     C                   SUB(H)    V             AP(2)
     C                   EVAL      MSG = '110 SUB(H) -2.55 AP(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '110 SUB(H) -2.55 AP(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AP(J) = 10
     C                   SUB(H)    V             AP(J)
     C                   EVAL      MSG = '111 SUB(H) -2.55 AP(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '111 SUB(H) -2.55 AP(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AZ(J) = 10
     C                   SUB(H)    V             AZ(J)
     C                   EVAL      MSG = '112 SUB(H) -2.55 AZ(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '112 SUB(H) -2.55 AZ(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      AI(J) = 10
     C                   SUB(H)    V             AI(J)
     C                   EVAL      MSG = '113 SUB(H) -2.55 AI(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '113 SUB(H) -2.55 AI(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(2) = 10
     C                   SUB(H)    V             FA(2)
     C                   EVAL      MSG = '114 SUB(H) -2.55 FA(2) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '114 SUB(H) -2.55 FA(2) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FA(J) = 10
     C                   SUB(H)    V             FA(J)
     C                   EVAL      MSG = '115 SUB(H) -2.55 FA(J) ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(J))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '115 SUB(H) -2.55 FA(J) *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FZ = 10
     C                   SUB(H)    V             FZ
     C                   EVAL      MSG = '116 SUB(H) -2.55 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '116 SUB(H) -2.55 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FP = 10
     C                   SUB(H)    V             FP
     C                   EVAL      MSG = '117 SUB(H) -2.55 FP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '117 SUB(H) -2.55 FP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FI = 10
     C                   SUB(H)    V             FI
     C                   EVAL      MSG = '118 SUB(H) -2.55 FI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FI)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '118 SUB(H) -2.55 FI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      FB = 10
     C                   SUB(H)    V             FB
     C                   EVAL      MSG = '119 SUB(H) -2.55 FB ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FB)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '119 SUB(H) -2.55 FB *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.Z = 10
     C                   SUB(H)    V             DQ.Z
     C                   EVAL      MSG = '120 SUB(H) -2.55 DQ.Z ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.Z)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '120 SUB(H) -2.55 DQ.Z *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.P = 10
     C                   SUB(H)    V             DQ.P
     C                   EVAL      MSG = '121 SUB(H) -2.55 DQ.P ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.P)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '121 SUB(H) -2.55 DQ.P *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = -2.55
     C                   EVAL      DQ.I = 10
     C                   SUB(H)    V             DQ.I
     C                   EVAL      MSG = '122 SUB(H) -2.55 DQ.I ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(DQ.I)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '122 SUB(H) -2.55 DQ.I *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FU = 10
     C                   SUB(H)    V             FU
     C                   EVAL      MSG = '123 SUB(H) 2.55 FU ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FU)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '123 SUB(H) 2.55 FU *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(2) = 2.5
     C                   EVAL      FZ = 10
     C                   SUB(H)    AS(J)         FZ
     C                   EVAL      MSG = '124 SUB(H) source element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '124 SUB(H) source element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      DQ.S = 2.5
     C                   EVAL      FZ = 10
     C                   SUB(H)    DQ.S          FZ
     C                   EVAL      MSG = '125 SUB(H) source DQ.S ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '125 SUB(H) source DQ.S *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP(2) = 0
     C                   SUB(H)    V             AP(2)
     C                   EVAL      MSG = '126 SUB(H) 99999.5 element ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '126 SUB(H) 99999.5 element *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      FZ = 0
     C                   SUB(H)    V             FZ
     C                   EVAL      MSG = '127 SUB(H) 99999.5 FZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '127 SUB(H) 99999.5 FZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.5
     C     1             OCCUR     DSO
     C                   EVAL      OZ = 10
     C                   EVAL      OP = 10
     C     2             OCCUR     DSO
     C                   EVAL      OZ = 20
     C                   EVAL      OP = 20
     C                   SUB(H)    V             OZ
     C                   SUB(H)    V             OP
     C                   EVAL      MSG = '128 SUB(H) occurrence 2 ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(OZ)
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(OP)
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '128 SUB(H) occurrence 2 *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = 2.55
     C                   Z-ADD(H)  V             AP
     C                   EVAL      MSG = '129 Z-ADD(H) 2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '129 Z-ADD(H) 2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = -2.55
     C                   Z-ADD(H)  V             AP
     C                   EVAL      MSG = '130 Z-ADD(H) -2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '130 Z-ADD(H) -2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   Z-ADD(H)  AS            AP
     C                   EVAL      MSG = '131 Z-ADD(H) AS whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '131 Z-ADD(H) AS whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   Z-ADD(H)  A2            AP
     C                   EVAL      MSG = '132 Z-ADD(H) A2 DIM 2 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '132 Z-ADD(H) A2 DIM 2 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = 2.55
     C                   Z-ADD(H)  V             AZ
     C                   EVAL      MSG = '133 Z-ADD(H) 2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '133 Z-ADD(H) 2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = -2.55
     C                   Z-ADD(H)  V             AZ
     C                   EVAL      MSG = '134 Z-ADD(H) -2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '134 Z-ADD(H) -2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   Z-ADD(H)  AS            AZ
     C                   EVAL      MSG = '135 Z-ADD(H) AS whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '135 Z-ADD(H) AS whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   Z-ADD(H)  A2            AZ
     C                   EVAL      MSG = '136 Z-ADD(H) A2 DIM 2 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '136 Z-ADD(H) A2 DIM 2 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = 2.55
     C                   Z-ADD(H)  V             AI
     C                   EVAL      MSG = '137 Z-ADD(H) 2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '137 Z-ADD(H) 2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = -2.55
     C                   Z-ADD(H)  V             AI
     C                   EVAL      MSG = '138 Z-ADD(H) -2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '138 Z-ADD(H) -2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   Z-ADD(H)  AS            AI
     C                   EVAL      MSG = '139 Z-ADD(H) AS whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '139 Z-ADD(H) AS whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   Z-ADD(H)  A2            AI
     C                   EVAL      MSG = '140 Z-ADD(H) A2 DIM 2 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '140 Z-ADD(H) A2 DIM 2 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP = 0
     C                   Z-ADD(H)  V             AP
     C                   EVAL      MSG = '141 Z-ADD(H) whole overflow AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '141 Z-ADD(H) whole overflow AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA = 10
     C                   Z-ADD(H)  V             FA
     C                   EVAL      MSG = '142 Z-ADD(H) 2.55 whole FA ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(FA(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '142 Z-ADD(H) 2.55 whole FA *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = 2.55
     C                   ADD(H)    V             AP
     C                   EVAL      MSG = '143 ADD(H) 2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '143 ADD(H) 2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = -2.55
     C                   ADD(H)    V             AP
     C                   EVAL      MSG = '144 ADD(H) -2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '144 ADD(H) -2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   ADD(H)    AS            AP
     C                   EVAL      MSG = '145 ADD(H) AS whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '145 ADD(H) AS whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   ADD(H)    A2            AP
     C                   EVAL      MSG = '146 ADD(H) A2 DIM 2 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '146 ADD(H) A2 DIM 2 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C     AT            ADD(H)    AT            AP
     C                   EVAL      MSG = '147 AT ADD(H) AT whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '147 AT ADD(H) AT whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C     AS            ADD(H)    AT            AP
     C                   EVAL      MSG = '148 AS ADD(H) AT whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '148 AS ADD(H) AT whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C     AS            ADD(H)    0.25          AP
     C                   EVAL      MSG = '149 AS ADD(H) 0.25 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '149 AS ADD(H) 0.25 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = 2.55
     C                   ADD(H)    V             AZ
     C                   EVAL      MSG = '150 ADD(H) 2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '150 ADD(H) 2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = -2.55
     C                   ADD(H)    V             AZ
     C                   EVAL      MSG = '151 ADD(H) -2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '151 ADD(H) -2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   ADD(H)    AS            AZ
     C                   EVAL      MSG = '152 ADD(H) AS whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '152 ADD(H) AS whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   ADD(H)    A2            AZ
     C                   EVAL      MSG = '153 ADD(H) A2 DIM 2 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '153 ADD(H) A2 DIM 2 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C     AT            ADD(H)    AT            AZ
     C                   EVAL      MSG = '154 AT ADD(H) AT whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '154 AT ADD(H) AT whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C     AS            ADD(H)    AT            AZ
     C                   EVAL      MSG = '155 AS ADD(H) AT whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '155 AS ADD(H) AT whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C     AS            ADD(H)    0.25          AZ
     C                   EVAL      MSG = '156 AS ADD(H) 0.25 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '156 AS ADD(H) 0.25 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = 2.55
     C                   ADD(H)    V             AI
     C                   EVAL      MSG = '157 ADD(H) 2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '157 ADD(H) 2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = -2.55
     C                   ADD(H)    V             AI
     C                   EVAL      MSG = '158 ADD(H) -2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '158 ADD(H) -2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   ADD(H)    AS            AI
     C                   EVAL      MSG = '159 ADD(H) AS whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '159 ADD(H) AS whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   ADD(H)    A2            AI
     C                   EVAL      MSG = '160 ADD(H) A2 DIM 2 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '160 ADD(H) A2 DIM 2 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C     AT            ADD(H)    AT            AI
     C                   EVAL      MSG = '161 AT ADD(H) AT whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '161 AT ADD(H) AT whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C     AS            ADD(H)    AT            AI
     C                   EVAL      MSG = '162 AS ADD(H) AT whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '162 AS ADD(H) AT whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C     AS            ADD(H)    0.25          AI
     C                   EVAL      MSG = '163 AS ADD(H) 0.25 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '163 AS ADD(H) 0.25 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA = 10
     C                   ADD(H)    V             FA
     C                   EVAL      MSG = '164 ADD(H) 2.55 whole FA ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(FA(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '164 ADD(H) 2.55 whole FA *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI(1) = 1
     C                   EVAL      AI(2) = 2
     C                   EVAL      AI(3) = 3
     C                   EVAL      AP = 0
     C     AI            ADD(H)    AS            AP
     C                   EVAL      MSG = '165 ADD(H) int array first ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '165 ADD(H) int array first *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI(1) = 1
     C                   EVAL      AI(2) = 2
     C                   EVAL      AI(3) = 3
     C                   EVAL      AP = 0
     C     AS            ADD(H)    AI            AP
     C                   EVAL      MSG = '166 ADD(H) int array second ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '166 ADD(H) int array second *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = 2.55
     C                   Z-SUB(H)  V             AP
     C                   EVAL      MSG = '167 Z-SUB(H) 2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '167 Z-SUB(H) 2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AP = 10
     C                   EVAL      V = -2.55
     C                   Z-SUB(H)  V             AP
     C                   EVAL      MSG = '168 Z-SUB(H) -2.55 whole AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '168 Z-SUB(H) -2.55 whole AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = 2.55
     C                   Z-SUB(H)  V             AZ
     C                   EVAL      MSG = '169 Z-SUB(H) 2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '169 Z-SUB(H) 2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AZ = 10
     C                   EVAL      V = -2.55
     C                   Z-SUB(H)  V             AZ
     C                   EVAL      MSG = '170 Z-SUB(H) -2.55 whole AZ ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AZ(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AZ(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '170 Z-SUB(H) -2.55 whole AZ *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = 2.55
     C                   Z-SUB(H)  V             AI
     C                   EVAL      MSG = '171 Z-SUB(H) 2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '171 Z-SUB(H) 2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      AS(1) = 1.5
     C                   EVAL      AS(2) = -2.5
     C                   EVAL      AS(3) = 3.499
     C                   EVAL      AT(1) = 1.25
     C                   EVAL      AT(2) = -1.25
     C                   EVAL      AT(3) = 1.249
     C                   EVAL      A2(1) = 1.5
     C                   EVAL      A2(2) = 2.5
     C                   EVAL      AI = 10
     C                   EVAL      V = -2.55
     C                   Z-SUB(H)  V             AI
     C                   EVAL      MSG = '172 Z-SUB(H) -2.55 whole AI ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AI(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(2))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AI(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '172 Z-SUB(H) -2.55 whole AI *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 99999.5
     C                   EVAL      AP = 0
     C                   Z-SUB(H)  V             AP
     C                   EVAL      MSG = '173 Z-SUB(H) whole overflow AP ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(AP(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(AP(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '173 Z-SUB(H) whole overflow AP *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   MONITOR
     C                   EVAL      V = 2.55
     C                   EVAL      FA = 10
     C                   Z-SUB(H)  V             FA
     C                   EVAL      MSG = '174 Z-SUB(H) 2.55 whole FA ['
     C                   EVAL      MSG = %TRIMR(MSG) + %CHAR(FA(1))
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(FA(3))
     C                   EVAL      MSG = %TRIMR(MSG) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = '174 Z-SUB(H) 2.55 whole FA *ERROR'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
