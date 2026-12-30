      * IBMI1087B: control characters and long numbers converted by
      * %INT, %INTH and %DEC (jariko issue 1087).
      * Run by Ibmi1087Test.controlCharactersAndLongNumbers.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, VARYING = string of varying length); C = code.
      * MONITOR catches the error of the conversion: 105 = the string
      * is not a number, 103 = the number does not fit. Each case
      * shows its result between [ ] with DSPLY, and has the expected
      * one in its comment.
     D M               S             52
     D V               S             40    VARYING
     D R               S             35    VARYING
      * I01 %INT(V) of x'05F7' [E105]
     C                   EVAL      V = x'05F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I01 [' + R + ']'
     C     M             DSPLY
      * I02 %INT(V) of x'F705' [E105]
     C                   EVAL      V = x'F705'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I02 [' + R + ']'
     C     M             DSPLY
      * I03 %INT(V) of x'00F7' [E105]
     C                   EVAL      V = x'00F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I03 [' + R + ']'
     C     M             DSPLY
      * I04 %INT(V) of x'F700' [E105]
     C                   EVAL      V = x'F700'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I04 [' + R + ']'
     C     M             DSPLY
      * I05 %INT(V) of x'0D25F7' [E105]
     C                   EVAL      V = x'0D25F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I05 [' + R + ']'
     C     M             DSPLY
      * I06 %INT(V) of x'6005F7' [E105]
     C                   EVAL      V = x'6005F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I06 [' + R + ']'
     C     M             DSPLY
      * I07 %INT(V) of x'F741' [E105]
     C                   EVAL      V = x'F741'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I07 [' + R + ']'
     C     M             DSPLY
      * I08 %INT(V) of '12345678901234567890' [E103]
     C                   EVAL      V = '12345678901234567890'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I08 [' + R + ']'
     C     M             DSPLY
      * I09 %INT(V) of '99999999999999999999999999999999' [E103]
     C                   EVAL      V = '99999999999999999999999999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I09 [' + R + ']'
     C     M             DSPLY
      * I10 %INT(V) of '0000000000000000000000000000000000012' [12]
     C                   EVAL      V = '0000000000000000000000000000000000012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I10 [' + R + ']'
     C     M             DSPLY
      * I11 %INT(V) of '1.234567890123456789012345' [1]
     C                   EVAL      V = '1.234567890123456789012345'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I11 [' + R + ']'
     C     M             DSPLY
      * I12 %INT(V) of '-922337203685477580.9' [-922337203685477580]
     C                   EVAL      V = '-922337203685477580.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I12 [' + R + ']'
     C     M             DSPLY
      * I13 %INT(V) of '1234567890.5-' [-1234567890]
     C                   EVAL      V = '1234567890.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I13 [' + R + ']'
     C     M             DSPLY
      * H01 %INTH(V) of x'05F7' [E105]
     C                   EVAL      V = x'05F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H01 [' + R + ']'
     C     M             DSPLY
      * H02 %INTH(V) of x'F705' [E105]
     C                   EVAL      V = x'F705'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H02 [' + R + ']'
     C     M             DSPLY
      * H03 %INTH(V) of x'00F7' [E105]
     C                   EVAL      V = x'00F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H03 [' + R + ']'
     C     M             DSPLY
      * H04 %INTH(V) of x'F700' [E105]
     C                   EVAL      V = x'F700'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H04 [' + R + ']'
     C     M             DSPLY
      * H05 %INTH(V) of x'0D25F7' [E105]
     C                   EVAL      V = x'0D25F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H05 [' + R + ']'
     C     M             DSPLY
      * H06 %INTH(V) of x'6005F7' [E105]
     C                   EVAL      V = x'6005F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H06 [' + R + ']'
     C     M             DSPLY
      * H07 %INTH(V) of x'F741' [E105]
     C                   EVAL      V = x'F741'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H07 [' + R + ']'
     C     M             DSPLY
      * H08 %INTH(V) of '12345678901234567890' [E103]
     C                   EVAL      V = '12345678901234567890'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H08 [' + R + ']'
     C     M             DSPLY
      * H09 %INTH(V) of '99999999999999999999999999999999' [E103]
     C                   EVAL      V = '99999999999999999999999999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H09 [' + R + ']'
     C     M             DSPLY
      * H10 %INTH(V) of '0000000000000000000000000000000000012' [12]
     C                   EVAL      V = '0000000000000000000000000000000000012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H10 [' + R + ']'
     C     M             DSPLY
      * H11 %INTH(V) of '1.234567890123456789012345' [1]
     C                   EVAL      V = '1.234567890123456789012345'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H11 [' + R + ']'
     C     M             DSPLY
      * H12 %INTH(V) of '-922337203685477580.9' [-922337203685477581]
     C                   EVAL      V = '-922337203685477580.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H12 [' + R + ']'
     C     M             DSPLY
      * H13 %INTH(V) of '1234567890.5-' [-1234567891]
     C                   EVAL      V = '1234567890.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H13 [' + R + ']'
     C     M             DSPLY
      * D01 %DEC(V: 30: 3) of x'05F7' [E105]
     C                   EVAL      V = x'05F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D01 [' + R + ']'
     C     M             DSPLY
      * D02 %DEC(V: 30: 3) of x'F705' [E105]
     C                   EVAL      V = x'F705'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D02 [' + R + ']'
     C     M             DSPLY
      * D03 %DEC(V: 30: 3) of x'00F7' [E105]
     C                   EVAL      V = x'00F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D03 [' + R + ']'
     C     M             DSPLY
      * D04 %DEC(V: 30: 3) of x'F700' [E105]
     C                   EVAL      V = x'F700'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D04 [' + R + ']'
     C     M             DSPLY
      * D05 %DEC(V: 30: 3) of x'0D25F7' [E105]
     C                   EVAL      V = x'0D25F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D05 [' + R + ']'
     C     M             DSPLY
      * D06 %DEC(V: 30: 3) of x'6005F7' [E105]
     C                   EVAL      V = x'6005F7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D06 [' + R + ']'
     C     M             DSPLY
      * D07 %DEC(V: 30: 3) of x'F741' [E105]
     C                   EVAL      V = x'F741'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D07 [' + R + ']'
     C     M             DSPLY
      * D08 %DEC(V: 30: 3) of '12345678901234567890' [12345678901234567890.000]
     C                   EVAL      V = '12345678901234567890'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D08 [' + R + ']'
     C     M             DSPLY
      * D09 %DEC(V: 30: 3) of '99999999999999999999999999999999' [E103]
     C                   EVAL      V = '99999999999999999999999999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D09 [' + R + ']'
     C     M             DSPLY
      * D10 %DEC(V: 30: 3) of '0000000000000000000000000000000000012' [12.000]
     C                   EVAL      V = '0000000000000000000000000000000000012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D10 [' + R + ']'
     C     M             DSPLY
      * D11 %DEC(V: 30: 3) of '1.234567890123456789012345' [1.234]
     C                   EVAL      V = '1.234567890123456789012345'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D11 [' + R + ']'
     C     M             DSPLY
      * D12 %DEC(V: 30: 3) of '-922337203685477580.9' [-922337203685477580.900]
     C                   EVAL      V = '-922337203685477580.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D12 [' + R + ']'
     C     M             DSPLY
      * D13 %DEC(V: 30: 3) of '1234567890.5-' [-1234567890.500]
     C                   EVAL      V = '1234567890.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 30: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'E103'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D13 [' + R + ']'
     C     M             DSPLY
     C                   SETON                                        LR
