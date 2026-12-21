     D DS1             DS
     D  VF                            5    VARYING
     D  CF                            3    INZ('xyz')
     D  NF                            5S 0 INZ(7)
     D DS2             DS                  INZ
     D  VG                            5    VARYING
     D  CG                            3
     D DS3             DS
     D  VH                            5    VARYING INZ('ab')
     D DS4             DS                  QUALIFIED
     D  VQ                            5    VARYING
     D DS5             DS                  OCCURS(2)
     D  VO                            5    VARYING
     D DS6             DS
     D  VA                            4    VARYING DIM(2)
     D  CA                            2    INZ('zz')
     D DS7             DS                  LIKEDS(DS1)
     D DS8             DS
     D  VM                            5    VARYING
     D  CM                            3
     D DS9             DS
     D  VZ                            5    VARYING INZ
     D  VY                            4    VARYING INZ DIM(2)
     D  VX                            5    VARYING
     D  CZ                            2    INZ('qq')
     D DSL             DS
     D  VP                            3    VARYING
     D  CP                            2    INZ('xy')
     D VMV             S              5    VARYING
     D DSM             DS
     D  CMV                          10
     D DSN             DS
     D  VLG                        9000    VARYING
     D R               S             60    VARYING
     D T               S              5    VARYING
     D TL              S              2
     C                   MONITOR   
     C                   EVAL      R = 'A02 ' + %CHAR(%LEN(VG))
     C                   EVAL      R = R + '[' + VG + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'A02 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   MONITOR   
     C                   EVAL      R = 'A03 ' + %CHAR(%LEN(VH))
     C                   EVAL      R = R + '[' + VH + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'A03 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   EVAL      R = 'A05 ' + %CHAR(%SIZE(DS1))
     C                   EVAL      R = R + ' ' + %CHAR(%SIZE(DS3))
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   EVAL      R = 'B01 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      VF = ''
     C                   EVAL      R = 'B02 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      T = ''
     C                   EVAL      VF = T
     C                   EVAL      R = 'B03 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = '  '
     C                   EVAL      R = 'B04 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab '
     C                   EVAL      R = 'B05 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'abcde'
     C                   EVAL      R = 'B06 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ' ab'
     C                   EVAL      R = 'B07 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'a'
     C                   EVAL      VF = VF + 'x'
     C                   EVAL      R = 'B08 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'a'
     C                   EVAL      VF = VF + ' '
     C                   EVAL      R = 'B09 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      VF = *BLANKS
     C                   EVAL      R = 'B10 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'abcdefg'
     C                   EVAL      R = 'B11 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   EVAL      T = VF + 'x'
     C                   EVAL      R = 'B12 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      T = VF
     C                   EVAL      R = 'B13 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab '
     C                   EVAL      T = VF
     C                   EVAL      R = 'B14 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      CF = 'abc'
     C                   EVAL      NF = 12
     C                   EVAL      R = 'B15 ' + CF + ' ' + %CHAR(NF)
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'abcde'
     C                   EVAL      VF = 'a'
     C                   EVAL      R = 'B16 ' + CF + ' ' + %CHAR(NF)
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   EVAL      R = 'B17 ' + CF + ' ' + %CHAR(NF)
     C                   EVAL      R = R + ' ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      CF = 'abc'
     C                   EVAL      NF = 12
     C                   CLEAR                   DS1
     C                   EVAL      R = 'C01 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'C02 [' + CF + '] ' + %CHAR(NF)
     C     R             DSPLY     
     C                   EVAL      VH = 'cd'
     C                   RESET                   DS3
     C                   EVAL      R = 'C03 ' + %CHAR(%LEN(VH))
     C                   EVAL      R = R + '[' + VH + ']'
     C     R             DSPLY     
     C                   EVAL      DS4.VQ = 'ab'
     C                   CLEAR                   DS4
     C                   EVAL      R = 'C04 ' + %CHAR(%LEN(DS4.VQ))
     C                   EVAL      R = R + '[' + DS4.VQ + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   CLEAR                   VF
     C                   EVAL      R = 'C05 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VG = 'ab'
     C                   CLEAR                   DS2
     C                   EVAL      R = 'C06 ' + %CHAR(%LEN(VG))
     C                   EVAL      R = R + '[' + VG + ']'
     C     R             DSPLY     
     C                   EVAL      VG = 'ab'
     C                   RESET                   DS2
     C                   EVAL      R = 'C07 ' + %CHAR(%LEN(VG))
     C                   EVAL      R = R + '[' + VG + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      VF = *BLANKS
     C                   CLEAR                   DS1
     C                   EVAL      VF = VF + 'x'
     C                   EVAL      R = 'C08 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VA(1) = 'ab'
     C                   EVAL      VA(2) = 'cd'
     C                   EVAL      R = 'D01 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + '[' + VA(1) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'D02 ' + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + '[' + VA(2) + ']'
     C     R             DSPLY     
     C                   EVAL      VA(1) = ''
     C                   EVAL      R = 'D03 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + '[' + VA(1) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'D04 ' + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + '[' + VA(2) + ']'
     C     R             DSPLY     
     C                   EVAL      VA(1) = '  '
     C                   EVAL      R = 'D05 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + '[' + VA(1) + ']'
     C     R             DSPLY     
     C                   EVAL      VA(2) = 'c '
     C                   EVAL      R = 'D06 ' + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + '[' + VA(2) + ']'
     C     R             DSPLY     
     C                   CLEAR                   VA(1)
     C                   EVAL      R = 'D07 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + '[' + VA(1) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'D08 ' + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + '[' + VA(2) + ']'
     C     R             DSPLY     
     C                   EVAL      VA(1) = 'ab'
     C                   EVAL      VA(2) = 'cd'
     C                   CLEAR                   DS6
     C                   EVAL      R = 'D09 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + '[' + VA(1) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'D10 ' + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + '[' + VA(2) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'D11 [' + CA + ']'
     C     R             DSPLY     
     C                   EVAL      VA(1) = 'ab'
     C                   EVAL      VA(2) = 'cd'
     C                   EVAL      CA = 'qq'
     C                   EVAL      R = 'D12 ' + %CHAR(%LEN(VA(1)))
     C                   EVAL      R = R + %CHAR(%LEN(VA(2)))
     C                   EVAL      R = R + CA
     C     R             DSPLY     
     C     1             OCCUR     DS5
     C                   EVAL      VO = 'ab'
     C     2             OCCUR     DS5
     C                   EVAL      VO = ''
     C                   EVAL      R = 'F01 ' + %CHAR(%LEN(VO))
     C                   EVAL      R = R + '[' + VO + ']'
     C     R             DSPLY     
     C     1             OCCUR     DS5
     C                   EVAL      R = 'F02 ' + %CHAR(%LEN(VO))
     C                   EVAL      R = R + '[' + VO + ']'
     C     R             DSPLY     
     C     2             OCCUR     DS5
     C                   EVAL      VO = 'cd '
     C                   EVAL      R = 'F03 ' + %CHAR(%LEN(VO))
     C                   EVAL      R = R + '[' + VO + ']'
     C     R             DSPLY     
     C     1             OCCUR     DS5
     C                   EVAL      R = 'F04 ' + %CHAR(%LEN(VO))
     C                   EVAL      R = R + '[' + VO + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab '
     C                   EVAL      CF = 'abc'
     C                   EVAL      DS7 = DS1
     C                   EVAL      R = 'G01 ' + %CHAR(%LEN(DS7.VF))
     C                   EVAL      R = R + '[' + DS7.VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   EVAL      DS7 = DS1
     C                   EVAL      R = 'G02 ' + %CHAR(%LEN(DS7.VF))
     C                   EVAL      R = R + '[' + DS7.VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'abcde'
     C                   MOVEL     'xy'          VF
     C                   EVAL      R = 'H01 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'abcde'
     C                   MOVE      'xy'          VF
     C                   EVAL      R = 'H02 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   MOVEL     'x'           VF
     C                   EVAL      R = 'H03 ' + %CHAR(%LEN(VF))
     C                   EVAL      R = R + '[' + VF + ']'
     C     R             DSPLY     
     C                   EVAL      VF = '  '
     C                   EVAL      T = %TRIM(VF)
     C                   EVAL      R = 'I01 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   EVAL      T = %TRIM(VF)
     C                   EVAL      R = 'I02 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   EVAL      VF = ''
     C                   IF        VF = ' '
     C                   EVAL      R = 'I03 EQ'
     C                   ELSE      
     C                   EVAL      R = 'I03 NE'
     C                   ENDIF     
     C     R             DSPLY     
     C                   EVAL      VF = '  '
     C                   EVAL      TL = VF
     C                   EVAL      R = 'I04 [' + TL + ']'
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      R = 'I05 ' + %CHAR(%LEN(%SUBST(VF:1:1)))
     C     R             DSPLY     
     C                   EVAL      VF = 'ab'
     C                   EVAL      T = %SUBST(VF:2)
     C                   EVAL      R = 'I06 ' + %CHAR(%LEN(T))
     C                   EVAL      R = R + '[' + T + ']'
     C     R             DSPLY     
     C                   MONITOR   
     C                   EVAL      R = 'J01 ' + %CHAR(%LEN(VZ))
     C                   EVAL      R = R + '[' + VZ + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'J01 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   EVAL      VZ = 'ab'
     C                   EVAL      VY(1) = 'cd'
     C                   EVAL      VX = 'ef'
     C                   RESET                   DS9
     C                   MONITOR   
     C                   EVAL      R = 'J05 ' + %CHAR(%LEN(VZ))
     C                   EVAL      R = R + '[' + VZ + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'J05 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   EVAL      R = 'J08 [' + CZ + ']'
     C     R             DSPLY     
     C                   EVAL      VZ = 'ab'
     C                   CLEAR                   DS9
     C                   MONITOR   
     C                   EVAL      R = 'J11 ' + %CHAR(%LEN(VZ))
     C                   EVAL      R = R + '[' + VZ + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'J11 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   MONITOR   
     C                   EVAL      R = 'J12 ' + %CHAR(%LEN(VY(1)))
     C                   EVAL      R = R + '[' + VY(1) + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'J12 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   MONITOR   
     C                   EVAL      R = 'J13 ' + %CHAR(%LEN(VX))
     C                   EVAL      R = R + '[' + VX + ']'
     C     R             DSPLY     
     C                   ON-ERROR  00115
     C                   EVAL      R = 'J13 ERR 00115'
     C     R             DSPLY     
     C                   ENDMON    
     C                   EVAL      VP = 'ab'
     C                   EVAL      R = 'L01 ' + %CHAR(%SIZE(DSL))
     C     R             DSPLY     
     C                   EVAL      R = 'L02 [' + %SUBST(DSL:3:3) + ']'
     C     R             DSPLY     
     C                   EVAL      R = 'L03 [' + %SUBST(DSL:6:2) + ']'
     C     R             DSPLY     
     C                   EVAL      VP = 'abc'
     C                   EVAL      R = 'L04 [' + %SUBST(DSL:3:3) + ']'
     C                   EVAL      R = R + ' [' + CP + ']'
     C     R             DSPLY     
     C                   EVAL      VMV = 'abc'
     C                   MOVEL     VMV           DSM
     C                   EVAL      R = 'M01 [' + CMV + ']'
     C     R             DSPLY     
     C                   EVAL      DSM = *BLANKS
     C                   MOVE      VMV           DSM
     C                   EVAL      R = 'M02 [' + CMV + ']'
     C     R             DSPLY     
     C                   EVAL      VP = 'xy'
     C                   MOVEL     VP            DSM
     C                   EVAL      R = 'M03 [' + CMV + ']'
     C     R             DSPLY     
     C                   EVAL      DSM = *BLANKS
     C                   MOVE      VP            DSM
     C                   EVAL      R = 'M04 [' + CMV + ']'
     C     R             DSPLY     
     C                   EVAL      VMV = ''
     C                   MOVEL     VMV           DSM
     C                   EVAL      R = 'M05 [' + CMV + ']'
     C     R             DSPLY     
     C                   EVAL      VLG = 'ab'
     C                   EVAL      R = 'N01 ' + %CHAR(%LEN(VLG))
     C                   EVAL      R = R + '[' + VLG + ']'
     C     R             DSPLY     
     C                   EVAL      VLG = ' '
     C                   EVAL      R = 'N02 ' + %CHAR(%LEN(VLG))
     C     R             DSPLY     
     C                   EVAL      VLG = ''
     C                   EVAL      R = 'N03 ' + %CHAR(%LEN(VLG))
     C     R             DSPLY     
     C                   SETON                                        LR
