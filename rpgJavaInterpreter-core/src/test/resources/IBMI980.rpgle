      * Checks the initial value of data structure subfields when INZ is coded on
      * the subfield, on a structure with OCCURS or on a LIKEDS one (jariko issue
      * 980). Run by Ibmi980Test. A VARYING field holds a length and its text:
      * each line shows length and [text]. ERR is a value that cannot be read.
      * DS1 has no INZ: only the subfields that ask for it are initialised
     DDS1              DS
     D VY                             4    VARYING INZ DIM(2)
     D VZ                             4    VARYING INZ('ab') DIM(2)
      * DSI: a plain INZ structure, the model of LIKEDS; every type of subfield
     DDSI              DS                  INZ
     D IV                             5    VARYING
     D IW                             5    VARYING INZ('ab')
     D IA                             5    VARYING DIM(2)
     D IC                             3
     D IS                             5S 2
     D IP                             5P 2
     D IB                             9B 0
     D II                            10I 0
     D IU                             5U 0
     D IN                             5P 1 INZ(-12.5)
     D IPA                            3P 0 DIM(2)
     D ISA                            3S 0 DIM(2)
     D ICA                            2    DIM(2)
     D IIA                           10I 0 DIM(2)
     D IUA                            5U 0 DIM(2)
     D IBA                            9B 0 DIM(2)
      * DSO: INZ with OCCURS, two copies of the fields, OCCUR selects one
     DDSO              DS                  INZ OCCURS(2)
     D OV                             5    VARYING
     D OW                             5    VARYING INZ('ab')
     D OA                             5    VARYING DIM(2)
     D OC                             3
     D OS                             5S 2
     D OP                             5P 2
     D OB                             9B 0
     D OI                            10I 0
     D OU                             5U 0
     D ON                             5P 1 INZ(-12.5)
     D OPA                            3P 0 DIM(2)
     D OSA                            3S 0 DIM(2)
     D OCA                            2    DIM(2)
     D OIA                           10I 0 DIM(2)
     D OUA                            5U 0 DIM(2)
     D OBA                            9B 0 DIM(2)
      * DSN: OCCURS without INZ
     DDSN              DS                  OCCURS(2)
     D NV                             5    VARYING INZ
     D NW                             5    VARYING INZ('ab')
     D NP                             5P 2 INZ(7)
     D NC                             3    INZ('x')
      * DSL: LIKEDS(DSI) with INZ
     DDSL              DS                  LIKEDS(DSI) INZ
     DR                S             60    VARYING
     DI                S              3U 0
      * A: array subfields with INZ, structure without INZ;
      * expected 0[] for VY and 2[ab] for VZ
     C                   MONITOR
     C                   EVAL      R = 'A01 ' + %CHAR(%LEN(VY(1)))
     C                   EVAL      R = R + '[' + VY(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A02 ' + %CHAR(%LEN(VY(2)))
     C                   EVAL      R = R + '[' + VY(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A03 ' + %CHAR(%LEN(VZ(1)))
     C                   EVAL      R = R + '[' + VZ(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A04 ' + %CHAR(%LEN(VZ(2)))
     C                   EVAL      R = R + '[' + VZ(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A04 ERR'
     C                   ENDMON
     C     R             DSPLY
      * B, C: first and second occurrence of the INZ OCCURS structure; expected:
      * 0[] for V, A; 2[ab] for W; blanks for C, CA; -12.5 for N; 0 for numbers
     C     1             OCCUR     DSO
     C                   MONITOR
     C                   EVAL      R = 'B01 ' + %CHAR(%LEN(OV))
     C                   EVAL      R = R + '[' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B02 ' + %CHAR(%LEN(OW))
     C                   EVAL      R = R + '[' + OW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B03 ' + %CHAR(%LEN(OA(1)))
     C                   EVAL      R = R + '[' + OA(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B04 ' + %CHAR(%LEN(OA(2)))
     C                   EVAL      R = R + '[' + OA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B04 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B05 ' + '[' + OC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B05 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B06 ' + %CHAR(OS)
     C                   ON-ERROR
     C                   EVAL      R = 'B06 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B07 ' + %CHAR(OP)
     C                   ON-ERROR
     C                   EVAL      R = 'B07 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B08 ' + %CHAR(OB)
     C                   ON-ERROR
     C                   EVAL      R = 'B08 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B09 ' + %CHAR(OI)
     C                   ON-ERROR
     C                   EVAL      R = 'B09 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B10 ' + %CHAR(OU)
     C                   ON-ERROR
     C                   EVAL      R = 'B10 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B11 ' + %CHAR(ON)
     C                   ON-ERROR
     C                   EVAL      R = 'B11 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B12 ' + %CHAR(OPA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'B12 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B13 ' + %CHAR(OSA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'B13 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B14 ' + '[' + OCA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B14 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B15 ' + %CHAR(OIA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'B15 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B16 ' + %CHAR(OUA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'B16 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B17 ' + %CHAR(OBA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'B17 ERR'
     C                   ENDMON
     C     R             DSPLY
     C     2             OCCUR     DSO
     C                   MONITOR
     C                   EVAL      R = 'C01 ' + %CHAR(%LEN(OV))
     C                   EVAL      R = R + '[' + OV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C02 ' + %CHAR(%LEN(OW))
     C                   EVAL      R = R + '[' + OW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C03 ' + %CHAR(%LEN(OA(1)))
     C                   EVAL      R = R + '[' + OA(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C04 ' + %CHAR(%LEN(OA(2)))
     C                   EVAL      R = R + '[' + OA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C04 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C05 ' + '[' + OC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C05 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C06 ' + %CHAR(OS)
     C                   ON-ERROR
     C                   EVAL      R = 'C06 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C07 ' + %CHAR(OP)
     C                   ON-ERROR
     C                   EVAL      R = 'C07 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C08 ' + %CHAR(OB)
     C                   ON-ERROR
     C                   EVAL      R = 'C08 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C09 ' + %CHAR(OI)
     C                   ON-ERROR
     C                   EVAL      R = 'C09 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C10 ' + %CHAR(OU)
     C                   ON-ERROR
     C                   EVAL      R = 'C10 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C11 ' + %CHAR(ON)
     C                   ON-ERROR
     C                   EVAL      R = 'C11 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C12 ' + %CHAR(OPA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'C12 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C13 ' + %CHAR(OSA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'C13 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C14 ' + '[' + OCA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'C14 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C15 ' + %CHAR(OIA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'C15 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C16 ' + %CHAR(OUA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'C16 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'C17 ' + %CHAR(OBA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'C17 ERR'
     C                   ENDMON
     C     R             DSPLY
      * D, E: the two occurrences of the structure without INZ; expected:
      * 0[], 2[ab], 7.00 and [x  ]
     C     1             OCCUR     DSN
     C                   MONITOR
     C                   EVAL      R = 'D01 ' + %CHAR(%LEN(NV))
     C                   EVAL      R = R + '[' + NV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'D01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'D02 ' + %CHAR(%LEN(NW))
     C                   EVAL      R = R + '[' + NW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'D02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'D03 ' + %CHAR(NP)
     C                   ON-ERROR
     C                   EVAL      R = 'D03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'D04 ' + '[' + NC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'D04 ERR'
     C                   ENDMON
     C     R             DSPLY
     C     2             OCCUR     DSN
     C                   MONITOR
     C                   EVAL      R = 'E01 ' + %CHAR(%LEN(NV))
     C                   EVAL      R = R + '[' + NV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'E01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'E02 ' + %CHAR(%LEN(NW))
     C                   EVAL      R = R + '[' + NW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'E02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'E03 ' + %CHAR(NP)
     C                   ON-ERROR
     C                   EVAL      R = 'E03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'E04 ' + '[' + NC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'E04 ERR'
     C                   ENDMON
     C     R             DSPLY
      * F: the LIKEDS(DSI) INZ structure, fields named DSL.xx; expected: 0[] for
      * all varying ones, blanks for text, 0 (with the field decimals) for numbers
     C                   MONITOR
     C                   EVAL      R = 'F01 ' + %CHAR(%LEN(DSL.IV))
     C                   EVAL      R = R + '[' + DSL.IV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F02 ' + %CHAR(%LEN(DSL.IW))
     C                   EVAL      R = R + '[' + DSL.IW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F03 ' + %CHAR(%LEN(DSL.IA(1)))
     C                   EVAL      R = R + '[' + DSL.IA(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F04 ' + %CHAR(%LEN(DSL.IA(2)))
     C                   EVAL      R = R + '[' + DSL.IA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F04 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F05 ' + '[' + DSL.IC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F05 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F06 ' + %CHAR(DSL.IS)
     C                   ON-ERROR
     C                   EVAL      R = 'F06 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F07 ' + %CHAR(DSL.IP)
     C                   ON-ERROR
     C                   EVAL      R = 'F07 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F08 ' + %CHAR(DSL.IB)
     C                   ON-ERROR
     C                   EVAL      R = 'F08 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F09 ' + %CHAR(DSL.II)
     C                   ON-ERROR
     C                   EVAL      R = 'F09 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F10 ' + %CHAR(DSL.IU)
     C                   ON-ERROR
     C                   EVAL      R = 'F10 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F11 ' + %CHAR(DSL.IN)
     C                   ON-ERROR
     C                   EVAL      R = 'F11 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F12 ' + %CHAR(DSL.IPA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'F12 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F13 ' + %CHAR(DSL.ISA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'F13 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F14 ' + '[' + DSL.ICA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'F14 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F15 ' + %CHAR(DSL.IIA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'F15 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F16 ' + %CHAR(DSL.IUA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'F16 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'F17 ' + %CHAR(DSL.IBA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'F17 ERR'
     C                   ENDMON
     C     R             DSPLY
      * G: the model itself, a plain INZ structure; expected: 0[] for V, A,
      * 2[ab] for W, blanks for C, CA, -12.5 for N, 0 for numbers
     C                   MONITOR
     C                   EVAL      R = 'G01 ' + %CHAR(%LEN(IV))
     C                   EVAL      R = R + '[' + IV + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G02 ' + %CHAR(%LEN(IW))
     C                   EVAL      R = R + '[' + IW + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G03 ' + %CHAR(%LEN(IA(1)))
     C                   EVAL      R = R + '[' + IA(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G04 ' + %CHAR(%LEN(IA(2)))
     C                   EVAL      R = R + '[' + IA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G04 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G05 ' + '[' + IC + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G05 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G06 ' + %CHAR(IS)
     C                   ON-ERROR
     C                   EVAL      R = 'G06 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G07 ' + %CHAR(IP)
     C                   ON-ERROR
     C                   EVAL      R = 'G07 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G08 ' + %CHAR(IB)
     C                   ON-ERROR
     C                   EVAL      R = 'G08 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G09 ' + %CHAR(II)
     C                   ON-ERROR
     C                   EVAL      R = 'G09 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G10 ' + %CHAR(IU)
     C                   ON-ERROR
     C                   EVAL      R = 'G10 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G11 ' + %CHAR(IN)
     C                   ON-ERROR
     C                   EVAL      R = 'G11 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G12 ' + %CHAR(IPA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'G12 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G13 ' + %CHAR(ISA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'G13 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G14 ' + '[' + ICA(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'G14 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G15 ' + %CHAR(IIA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'G15 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G16 ' + %CHAR(IUA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'G16 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'G17 ' + %CHAR(IBA(2))
     C                   ON-ERROR
     C                   EVAL      R = 'G17 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
