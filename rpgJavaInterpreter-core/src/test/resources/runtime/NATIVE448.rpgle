      * NATIVE448: indicator fields of data structures (type N) read and
      * assigned, a data structure with occurrences in %TRIM and %ELEM,
      * and an array field of packed numbers copied into a string. Run
      * by NativeRuntimeTest.indicatorFieldsOccurrencesAndArrayFields,
      * which expects the same output on both runtimes and no statement
      * left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; N = indicator, '1' or '0'; DS = data
      * structure, its fields on the lines that follow; QUALIFIED = its
      * fields named DS.FIELD; LIKEDS(X) = a structure with the fields of
      * X; OCCURS(n) = n copies of the structure, one current at a time;
      * P = packed number; DIM(n) = array of n elements); C = code.
      * EVAL = assignment; + joins strings (an indicator joined gives '1'
      * or '0'); *ON and *OFF = the indicator values; *INnn = indicator
      * nn; OCCUR = makes an occurrence current; %TRIM = the text without
      * blanks around it; %ELEM = the number of occurrences; %CHAR = a
      * value as text; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DDSM              DS                  INZ
     D MN                              N   INZ(*ON)
     DDSL              DS                  LIKEDS(DSM) INZ
     DDSQ              DS                  QUALIFIED
     D QN                              N   INZ(*ON)
     DOC               DS                  OCCURS(4)
     D OF1                            3
     D OF2                            2
     DDSA              DS
     D XI                             7P 2 DIM(3)
     DDSB              DS
     D YI                             7P 2 DIM(3)
     DXSTR             S             12
     DN                S              5  0
     DR                S             40    VARYING
      * Indicator fields joined to a string: MN and DSQ.QN are '1'; DSL
      * has the fields of DSM at their defaults, so DSL.MN is '0'. Then
      * *OFF assigned to MN. Expected: E 110 and E 0
     C                   EVAL      R = 'E ' + MN + DSQ.QN + DSL.MN
     C     R             DSPLY
     C                   EVAL      MN = *OFF
     C                   EVAL      R = 'E ' + MN
     C     R             DSPLY
      * The second occurrence of OC, its first field set: %TRIM gives
      * its characters without the blanks, %ELEM the 4 occurrences.
      * Expected: [ab]44
     C     2             OCCUR     OC
     C                   EVAL      OF1 = 'ab'
     C                   EVAL      R = '[' + %TRIM(OC) + ']'
     C                   EVAL      R = R + %CHAR(%ELEM(OC))
     C                   EVAL      N = %ELEM(OC)
     C                   EVAL      R = R + %CHAR(N)
     C     R             DSPLY
      * Indicator fields into indicators 35 and 36. Expected: 01
     C                   EVAL      *IN35 = MN
     C                   EVAL      *IN36 = DSQ.QN
     C                   EVAL      R = '' + *IN35 + *IN36
     C     R             DSPLY
      * The packed array XI copied into the string XSTR as it is stored,
      * then XSTR into the structure DSB: its array YI reads the same
      * numbers. Expected: -12.503.00
     C                   EVAL      XI(1) = -12.5
     C                   EVAL      XI(2) = 3
     C                   EVAL      XSTR = XI
     C                   EVAL      DSB = XSTR
     C                   EVAL      R = %CHAR(YI(1)) + %CHAR(YI(2))
     C     R             DSPLY
     C                   SETON                                        LR
