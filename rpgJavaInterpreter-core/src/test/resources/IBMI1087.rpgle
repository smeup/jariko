      * IBMI1087: the strings that %INT, %INTH and %DEC accept, with
      * blanks, signs and decimal points (jariko issue 1087).
      * Run by Ibmi1087Test.stringsConvertedToNumbers.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, VARYING = string of varying length); C = code.
      * MONITOR catches the error of the conversion: 105 = the string
      * is not a number, 103 = the number does not fit. Each case
      * shows its result between [ ] with DSPLY, and has the expected
      * one in its comment.
     D M               S             52
     D V               S             20    VARYING
     D R               S             30    VARYING
      * I01 %INT(V) of '123' [123]
     C                   EVAL      V = '123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I01 [' + R + ']'
     C     M             DSPLY
      * I02 %INT(V) of '45-' [-45]
     C                   EVAL      V = '45-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I02 [' + R + ']'
     C     M             DSPLY
      * I03 %INT(V) of '45 -' [-45]
     C                   EVAL      V = '45 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I03 [' + R + ']'
     C     M             DSPLY
      * I04 %INT(V) of '45- ' [-45]
     C                   EVAL      V = '45- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I04 [' + R + ']'
     C     M             DSPLY
      * I05 %INT(V) of '45+' [45]
     C                   EVAL      V = '45+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I05 [' + R + ']'
     C     M             DSPLY
      * I06 %INT(V) of '45 +' [45]
     C                   EVAL      V = '45 +'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I06 [' + R + ']'
     C     M             DSPLY
      * I07 %INT(V) of '+45' [45]
     C                   EVAL      V = '+45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I07 [' + R + ']'
     C     M             DSPLY
      * I08 %INT(V) of '+ 45' [45]
     C                   EVAL      V = '+ 45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I08 [' + R + ']'
     C     M             DSPLY
      * I09 %INT(V) of '-45' [-45]
     C                   EVAL      V = '-45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I09 [' + R + ']'
     C     M             DSPLY
      * I10 %INT(V) of '- 7' [-7]
     C                   EVAL      V = '- 7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I10 [' + R + ']'
     C     M             DSPLY
      * I11 %INT(V) of '-  7' [-7]
     C                   EVAL      V = '-  7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I11 [' + R + ']'
     C     M             DSPLY
      * I12 %INT(V) of ' - 7 ' [-7]
     C                   EVAL      V = ' - 7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I12 [' + R + ']'
     C     M             DSPLY
      * I13 %INT(V) of '+  8' [8]
     C                   EVAL      V = '+  8'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I13 [' + R + ']'
     C     M             DSPLY
      * I14 %INT(V) of '  7 ' [7]
     C                   EVAL      V = '  7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I14 [' + R + ']'
     C     M             DSPLY
      * I15 %INT(V) of '-7.5' [-7]
     C                   EVAL      V = '-7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I15 [' + R + ']'
     C     M             DSPLY
      * I16 %INT(V) of '7.5-' [-7]
     C                   EVAL      V = '7.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I16 [' + R + ']'
     C     M             DSPLY
      * I17 %INT(V) of '7.5 -' [-7]
     C                   EVAL      V = '7.5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I17 [' + R + ']'
     C     M             DSPLY
      * I18 %INT(V) of '- 7.5' [-7]
     C                   EVAL      V = '- 7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I18 [' + R + ']'
     C     M             DSPLY
      * I19 %INT(V) of '-.5' [0]
     C                   EVAL      V = '-.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I19 [' + R + ']'
     C     M             DSPLY
      * I20 %INT(V) of '.5-' [0]
     C                   EVAL      V = '.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I20 [' + R + ']'
     C     M             DSPLY
      * I21 %INT(V) of '- .5' [0]
     C                   EVAL      V = '- .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I21 [' + R + ']'
     C     M             DSPLY
      * I22 %INT(V) of '5.' [5]
     C                   EVAL      V = '5.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I22 [' + R + ']'
     C     M             DSPLY
      * I23 %INT(V) of '.5' [0]
     C                   EVAL      V = '.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I23 [' + R + ']'
     C     M             DSPLY
      * I24 %INT(V) of '5,' [5]
     C                   EVAL      V = '5,'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I24 [' + R + ']'
     C     M             DSPLY
      * I25 %INT(V) of '-5,5-' [E105]
     C                   EVAL      V = '-5,5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I25 [' + R + ']'
     C     M             DSPLY
      * I26 %INT(V) of '3.9' [3]
     C                   EVAL      V = '3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I26 [' + R + ']'
     C     M             DSPLY
      * I27 %INT(V) of '-3.9' [-3]
     C                   EVAL      V = '-3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I27 [' + R + ']'
     C     M             DSPLY
      * I28 %INT(V) of '2.5' [2]
     C                   EVAL      V = '2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I28 [' + R + ']'
     C     M             DSPLY
      * I29 %INT(V) of '-2.5' [-2]
     C                   EVAL      V = '-2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I29 [' + R + ']'
     C     M             DSPLY
      * I30 %INT(V) of '2,5 -' [-2]
     C                   EVAL      V = '2,5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I30 [' + R + ']'
     C     M             DSPLY
      * I31 %INT(V) of '.' [E105]
     C                   EVAL      V = '.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I31 [' + R + ']'
     C     M             DSPLY
      * I32 %INT(V) of '-' [E105]
     C                   EVAL      V = '-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I32 [' + R + ']'
     C     M             DSPLY
      * I33 %INT(V) of '+' [E105]
     C                   EVAL      V = '+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I33 [' + R + ']'
     C     M             DSPLY
      * I34 %INT(V) of '- ' [E105]
     C                   EVAL      V = '- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I34 [' + R + ']'
     C     M             DSPLY
      * I35 %INT(V) of '--7' [E105]
     C                   EVAL      V = '--7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I35 [' + R + ']'
     C     M             DSPLY
      * I36 %INT(V) of '-7-' [E105]
     C                   EVAL      V = '-7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I36 [' + R + ']'
     C     M             DSPLY
      * I37 %INT(V) of '+-7' [E105]
     C                   EVAL      V = '+-7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I37 [' + R + ']'
     C     M             DSPLY
      * I38 %INT(V) of '-+7' [E105]
     C                   EVAL      V = '-+7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I38 [' + R + ']'
     C     M             DSPLY
      * I39 %INT(V) of '+7-' [E105]
     C                   EVAL      V = '+7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I39 [' + R + ']'
     C     M             DSPLY
      * I40 %INT(V) of '1 2' [12]
     C                   EVAL      V = '1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I40 [' + R + ']'
     C     M             DSPLY
      * I41 %INT(V) of '1 .5' [1]
     C                   EVAL      V = '1 .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I41 [' + R + ']'
     C     M             DSPLY
      * I42 %INT(V) of '1. 5' [1]
     C                   EVAL      V = '1. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I42 [' + R + ']'
     C     M             DSPLY
      * I43 %INT(V) of '1.2.3' [E105]
     C                   EVAL      V = '1.2.3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I43 [' + R + ']'
     C     M             DSPLY
      * I44 %INT(V) of '1,2,3' [E105]
     C                   EVAL      V = '1,2,3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I44 [' + R + ']'
     C     M             DSPLY
      * I45 %INT(V) of '1,234.5' [E105]
     C                   EVAL      V = '1,234.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I45 [' + R + ']'
     C     M             DSPLY
      * I46 %INT(V) of '1.234,5' [E105]
     C                   EVAL      V = '1.234,5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I46 [' + R + ']'
     C     M             DSPLY
      * I48 %INT(V) of '5$' [E105]
     C                   EVAL      V = '5$'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I48 [' + R + ']'
     C     M             DSPLY
      * I49 %INT(V) of '1e3' [E105]
     C                   EVAL      V = '1e3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I49 [' + R + ']'
     C     M             DSPLY
      * I50 %INT(V) of '1E3' [E105]
     C                   EVAL      V = '1E3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I50 [' + R + ']'
     C     M             DSPLY
      * I51 %INT(V) of '45CR' [E105]
     C                   EVAL      V = '45CR'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I51 [' + R + ']'
     C     M             DSPLY
      * I52 %INT(V) of 'CR45' [E105]
     C                   EVAL      V = 'CR45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I52 [' + R + ']'
     C     M             DSPLY
      * I53 %INT(V) of '1a' [E105]
     C                   EVAL      V = '1a'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I53 [' + R + ']'
     C     M             DSPLY
      * I54 %INT(V) of '(5)' [E105]
     C                   EVAL      V = '(5)'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I54 [' + R + ']'
     C     M             DSPLY
      * I55 %INT(V) of '0x1' [E105]
     C                   EVAL      V = '0x1'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I55 [' + R + ']'
     C     M             DSPLY
      * I56 %INT(V) of '00012' [12]
     C                   EVAL      V = '00012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I56 [' + R + ']'
     C     M             DSPLY
      * I57 %INT(V) of '-0' [0]
     C                   EVAL      V = '-0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I57 [' + R + ']'
     C     M             DSPLY
      * I58 %INT(V) of '0-' [0]
     C                   EVAL      V = '0-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I58 [' + R + ']'
     C     M             DSPLY
      * I59 %INT(V) of '- 0' [0]
     C                   EVAL      V = '- 0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I59 [' + R + ']'
     C     M             DSPLY
      * I60 %INT(V) of '' [E105]
     C                   EVAL      V = ''
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I60 [' + R + ']'
     C     M             DSPLY
      * I61 %INT(V) of '   ' [E105]
     C                   EVAL      V = '   '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I61 [' + R + ']'
     C     M             DSPLY
      * I62 %INT(V) of '*5' [E105]
     C                   EVAL      V = '*5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I62 [' + R + ']'
     C     M             DSPLY
      * I63 %INT(V) of '5%' [E105]
     C                   EVAL      V = '5%'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I63 [' + R + ']'
     C     M             DSPLY
      * I64 %INT(V) of '- 1 2' [-12]
     C                   EVAL      V = '- 1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I64 [' + R + ']'
     C     M             DSPLY
      * I65 %INT(V) of '1-2' [E105]
     C                   EVAL      V = '1-2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I65 [' + R + ']'
     C     M             DSPLY
      * I66 %INT(V) of '. 5' [0]
     C                   EVAL      V = '. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I66 [' + R + ']'
     C     M             DSPLY
      * I67 %INT(V) of '12 34-' [-1234]
     C                   EVAL      V = '12 34-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I67 [' + R + ']'
     C     M             DSPLY
      * I68 %INT(V) of '999999999' [999999999]
     C                   EVAL      V = '999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I68 [' + R + ']'
     C     M             DSPLY
      * I69 %INT(V) of '1234567890123' [1234567890123]
     C                   EVAL      V = '1234567890123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I69 [' + R + ']'
     C     M             DSPLY
      * I70 %INT(V) of '0000000000000007' [7]
     C                   EVAL      V = '0000000000000007'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INT(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'I70 [' + R + ']'
     C     M             DSPLY
      * H01 %INTH(V) of '123' [123]
     C                   EVAL      V = '123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H01 [' + R + ']'
     C     M             DSPLY
      * H02 %INTH(V) of '45-' [-45]
     C                   EVAL      V = '45-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H02 [' + R + ']'
     C     M             DSPLY
      * H03 %INTH(V) of '45 -' [-45]
     C                   EVAL      V = '45 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H03 [' + R + ']'
     C     M             DSPLY
      * H04 %INTH(V) of '45- ' [-45]
     C                   EVAL      V = '45- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H04 [' + R + ']'
     C     M             DSPLY
      * H05 %INTH(V) of '45+' [45]
     C                   EVAL      V = '45+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H05 [' + R + ']'
     C     M             DSPLY
      * H06 %INTH(V) of '45 +' [45]
     C                   EVAL      V = '45 +'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H06 [' + R + ']'
     C     M             DSPLY
      * H07 %INTH(V) of '+45' [45]
     C                   EVAL      V = '+45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H07 [' + R + ']'
     C     M             DSPLY
      * H08 %INTH(V) of '+ 45' [45]
     C                   EVAL      V = '+ 45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H08 [' + R + ']'
     C     M             DSPLY
      * H09 %INTH(V) of '-45' [-45]
     C                   EVAL      V = '-45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H09 [' + R + ']'
     C     M             DSPLY
      * H10 %INTH(V) of '- 7' [-7]
     C                   EVAL      V = '- 7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H10 [' + R + ']'
     C     M             DSPLY
      * H11 %INTH(V) of '-  7' [-7]
     C                   EVAL      V = '-  7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H11 [' + R + ']'
     C     M             DSPLY
      * H12 %INTH(V) of ' - 7 ' [-7]
     C                   EVAL      V = ' - 7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H12 [' + R + ']'
     C     M             DSPLY
      * H13 %INTH(V) of '+  8' [8]
     C                   EVAL      V = '+  8'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H13 [' + R + ']'
     C     M             DSPLY
      * H14 %INTH(V) of '  7 ' [7]
     C                   EVAL      V = '  7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H14 [' + R + ']'
     C     M             DSPLY
      * H15 %INTH(V) of '-7.5' [-8]
     C                   EVAL      V = '-7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H15 [' + R + ']'
     C     M             DSPLY
      * H16 %INTH(V) of '7.5-' [-8]
     C                   EVAL      V = '7.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H16 [' + R + ']'
     C     M             DSPLY
      * H17 %INTH(V) of '7.5 -' [-8]
     C                   EVAL      V = '7.5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H17 [' + R + ']'
     C     M             DSPLY
      * H18 %INTH(V) of '- 7.5' [-8]
     C                   EVAL      V = '- 7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H18 [' + R + ']'
     C     M             DSPLY
      * H19 %INTH(V) of '-.5' [-1]
     C                   EVAL      V = '-.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H19 [' + R + ']'
     C     M             DSPLY
      * H20 %INTH(V) of '.5-' [-1]
     C                   EVAL      V = '.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H20 [' + R + ']'
     C     M             DSPLY
      * H21 %INTH(V) of '- .5' [-1]
     C                   EVAL      V = '- .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H21 [' + R + ']'
     C     M             DSPLY
      * H22 %INTH(V) of '5.' [5]
     C                   EVAL      V = '5.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H22 [' + R + ']'
     C     M             DSPLY
      * H23 %INTH(V) of '.5' [1]
     C                   EVAL      V = '.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H23 [' + R + ']'
     C     M             DSPLY
      * H24 %INTH(V) of '5,' [5]
     C                   EVAL      V = '5,'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H24 [' + R + ']'
     C     M             DSPLY
      * H25 %INTH(V) of '-5,5-' [E105]
     C                   EVAL      V = '-5,5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H25 [' + R + ']'
     C     M             DSPLY
      * H26 %INTH(V) of '3.9' [4]
     C                   EVAL      V = '3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H26 [' + R + ']'
     C     M             DSPLY
      * H27 %INTH(V) of '-3.9' [-4]
     C                   EVAL      V = '-3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H27 [' + R + ']'
     C     M             DSPLY
      * H28 %INTH(V) of '2.5' [3]
     C                   EVAL      V = '2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H28 [' + R + ']'
     C     M             DSPLY
      * H29 %INTH(V) of '-2.5' [-3]
     C                   EVAL      V = '-2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H29 [' + R + ']'
     C     M             DSPLY
      * H30 %INTH(V) of '2,5 -' [-3]
     C                   EVAL      V = '2,5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H30 [' + R + ']'
     C     M             DSPLY
      * H31 %INTH(V) of '.' [E105]
     C                   EVAL      V = '.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H31 [' + R + ']'
     C     M             DSPLY
      * H32 %INTH(V) of '-' [E105]
     C                   EVAL      V = '-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H32 [' + R + ']'
     C     M             DSPLY
      * H33 %INTH(V) of '+' [E105]
     C                   EVAL      V = '+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H33 [' + R + ']'
     C     M             DSPLY
      * H34 %INTH(V) of '- ' [E105]
     C                   EVAL      V = '- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H34 [' + R + ']'
     C     M             DSPLY
      * H35 %INTH(V) of '--7' [E105]
     C                   EVAL      V = '--7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H35 [' + R + ']'
     C     M             DSPLY
      * H36 %INTH(V) of '-7-' [E105]
     C                   EVAL      V = '-7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H36 [' + R + ']'
     C     M             DSPLY
      * H37 %INTH(V) of '+-7' [E105]
     C                   EVAL      V = '+-7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H37 [' + R + ']'
     C     M             DSPLY
      * H38 %INTH(V) of '-+7' [E105]
     C                   EVAL      V = '-+7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H38 [' + R + ']'
     C     M             DSPLY
      * H39 %INTH(V) of '+7-' [E105]
     C                   EVAL      V = '+7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H39 [' + R + ']'
     C     M             DSPLY
      * H40 %INTH(V) of '1 2' [12]
     C                   EVAL      V = '1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H40 [' + R + ']'
     C     M             DSPLY
      * H41 %INTH(V) of '1 .5' [2]
     C                   EVAL      V = '1 .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H41 [' + R + ']'
     C     M             DSPLY
      * H42 %INTH(V) of '1. 5' [2]
     C                   EVAL      V = '1. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H42 [' + R + ']'
     C     M             DSPLY
      * H43 %INTH(V) of '1.2.3' [E105]
     C                   EVAL      V = '1.2.3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H43 [' + R + ']'
     C     M             DSPLY
      * H44 %INTH(V) of '1,2,3' [E105]
     C                   EVAL      V = '1,2,3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H44 [' + R + ']'
     C     M             DSPLY
      * H45 %INTH(V) of '1,234.5' [E105]
     C                   EVAL      V = '1,234.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H45 [' + R + ']'
     C     M             DSPLY
      * H46 %INTH(V) of '1.234,5' [E105]
     C                   EVAL      V = '1.234,5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H46 [' + R + ']'
     C     M             DSPLY
      * H48 %INTH(V) of '5$' [E105]
     C                   EVAL      V = '5$'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H48 [' + R + ']'
     C     M             DSPLY
      * H49 %INTH(V) of '1e3' [E105]
     C                   EVAL      V = '1e3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H49 [' + R + ']'
     C     M             DSPLY
      * H50 %INTH(V) of '1E3' [E105]
     C                   EVAL      V = '1E3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H50 [' + R + ']'
     C     M             DSPLY
      * H51 %INTH(V) of '45CR' [E105]
     C                   EVAL      V = '45CR'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H51 [' + R + ']'
     C     M             DSPLY
      * H52 %INTH(V) of 'CR45' [E105]
     C                   EVAL      V = 'CR45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H52 [' + R + ']'
     C     M             DSPLY
      * H53 %INTH(V) of '1a' [E105]
     C                   EVAL      V = '1a'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H53 [' + R + ']'
     C     M             DSPLY
      * H54 %INTH(V) of '(5)' [E105]
     C                   EVAL      V = '(5)'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H54 [' + R + ']'
     C     M             DSPLY
      * H55 %INTH(V) of '0x1' [E105]
     C                   EVAL      V = '0x1'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H55 [' + R + ']'
     C     M             DSPLY
      * H56 %INTH(V) of '00012' [12]
     C                   EVAL      V = '00012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H56 [' + R + ']'
     C     M             DSPLY
      * H57 %INTH(V) of '-0' [0]
     C                   EVAL      V = '-0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H57 [' + R + ']'
     C     M             DSPLY
      * H58 %INTH(V) of '0-' [0]
     C                   EVAL      V = '0-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H58 [' + R + ']'
     C     M             DSPLY
      * H59 %INTH(V) of '- 0' [0]
     C                   EVAL      V = '- 0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H59 [' + R + ']'
     C     M             DSPLY
      * H60 %INTH(V) of '' [E105]
     C                   EVAL      V = ''
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H60 [' + R + ']'
     C     M             DSPLY
      * H61 %INTH(V) of '   ' [E105]
     C                   EVAL      V = '   '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H61 [' + R + ']'
     C     M             DSPLY
      * H62 %INTH(V) of '*5' [E105]
     C                   EVAL      V = '*5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H62 [' + R + ']'
     C     M             DSPLY
      * H63 %INTH(V) of '5%' [E105]
     C                   EVAL      V = '5%'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H63 [' + R + ']'
     C     M             DSPLY
      * H64 %INTH(V) of '- 1 2' [-12]
     C                   EVAL      V = '- 1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H64 [' + R + ']'
     C     M             DSPLY
      * H65 %INTH(V) of '1-2' [E105]
     C                   EVAL      V = '1-2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H65 [' + R + ']'
     C     M             DSPLY
      * H66 %INTH(V) of '. 5' [1]
     C                   EVAL      V = '. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H66 [' + R + ']'
     C     M             DSPLY
      * H67 %INTH(V) of '12 34-' [-1234]
     C                   EVAL      V = '12 34-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H67 [' + R + ']'
     C     M             DSPLY
      * H68 %INTH(V) of '999999999' [999999999]
     C                   EVAL      V = '999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H68 [' + R + ']'
     C     M             DSPLY
      * H69 %INTH(V) of '1234567890123' [1234567890123]
     C                   EVAL      V = '1234567890123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H69 [' + R + ']'
     C     M             DSPLY
      * H70 %INTH(V) of '0000000000000007' [7]
     C                   EVAL      V = '0000000000000007'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%INTH(V))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'H70 [' + R + ']'
     C     M             DSPLY
      * D01 %DEC(V: 15: 3) of '123' [123.000]
     C                   EVAL      V = '123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D01 [' + R + ']'
     C     M             DSPLY
      * D02 %DEC(V: 15: 3) of '45-' [-45.000]
     C                   EVAL      V = '45-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D02 [' + R + ']'
     C     M             DSPLY
      * D03 %DEC(V: 15: 3) of '45 -' [-45.000]
     C                   EVAL      V = '45 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D03 [' + R + ']'
     C     M             DSPLY
      * D04 %DEC(V: 15: 3) of '45- ' [-45.000]
     C                   EVAL      V = '45- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D04 [' + R + ']'
     C     M             DSPLY
      * D05 %DEC(V: 15: 3) of '45+' [45.000]
     C                   EVAL      V = '45+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D05 [' + R + ']'
     C     M             DSPLY
      * D06 %DEC(V: 15: 3) of '45 +' [45.000]
     C                   EVAL      V = '45 +'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D06 [' + R + ']'
     C     M             DSPLY
      * D07 %DEC(V: 15: 3) of '+45' [45.000]
     C                   EVAL      V = '+45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D07 [' + R + ']'
     C     M             DSPLY
      * D08 %DEC(V: 15: 3) of '+ 45' [45.000]
     C                   EVAL      V = '+ 45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D08 [' + R + ']'
     C     M             DSPLY
      * D09 %DEC(V: 15: 3) of '-45' [-45.000]
     C                   EVAL      V = '-45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D09 [' + R + ']'
     C     M             DSPLY
      * D10 %DEC(V: 15: 3) of '- 7' [-7.000]
     C                   EVAL      V = '- 7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D10 [' + R + ']'
     C     M             DSPLY
      * D11 %DEC(V: 15: 3) of '-  7' [-7.000]
     C                   EVAL      V = '-  7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D11 [' + R + ']'
     C     M             DSPLY
      * D12 %DEC(V: 15: 3) of ' - 7 ' [-7.000]
     C                   EVAL      V = ' - 7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D12 [' + R + ']'
     C     M             DSPLY
      * D13 %DEC(V: 15: 3) of '+  8' [8.000]
     C                   EVAL      V = '+  8'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D13 [' + R + ']'
     C     M             DSPLY
      * D14 %DEC(V: 15: 3) of '  7 ' [7.000]
     C                   EVAL      V = '  7 '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D14 [' + R + ']'
     C     M             DSPLY
      * D15 %DEC(V: 15: 3) of '-7.5' [-7.500]
     C                   EVAL      V = '-7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D15 [' + R + ']'
     C     M             DSPLY
      * D16 %DEC(V: 15: 3) of '7.5-' [-7.500]
     C                   EVAL      V = '7.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D16 [' + R + ']'
     C     M             DSPLY
      * D17 %DEC(V: 15: 3) of '7.5 -' [-7.500]
     C                   EVAL      V = '7.5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D17 [' + R + ']'
     C     M             DSPLY
      * D18 %DEC(V: 15: 3) of '- 7.5' [-7.500]
     C                   EVAL      V = '- 7.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D18 [' + R + ']'
     C     M             DSPLY
      * D19 %DEC(V: 15: 3) of '-.5' [-.500]
     C                   EVAL      V = '-.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D19 [' + R + ']'
     C     M             DSPLY
      * D20 %DEC(V: 15: 3) of '.5-' [-.500]
     C                   EVAL      V = '.5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D20 [' + R + ']'
     C     M             DSPLY
      * D21 %DEC(V: 15: 3) of '- .5' [-.500]
     C                   EVAL      V = '- .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D21 [' + R + ']'
     C     M             DSPLY
      * D22 %DEC(V: 15: 3) of '5.' [5.000]
     C                   EVAL      V = '5.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D22 [' + R + ']'
     C     M             DSPLY
      * D23 %DEC(V: 15: 3) of '.5' [.500]
     C                   EVAL      V = '.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D23 [' + R + ']'
     C     M             DSPLY
      * D24 %DEC(V: 15: 3) of '5,' [5.000]
     C                   EVAL      V = '5,'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D24 [' + R + ']'
     C     M             DSPLY
      * D25 %DEC(V: 15: 3) of '-5,5-' [E105]
     C                   EVAL      V = '-5,5-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D25 [' + R + ']'
     C     M             DSPLY
      * D26 %DEC(V: 15: 3) of '3.9' [3.900]
     C                   EVAL      V = '3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D26 [' + R + ']'
     C     M             DSPLY
      * D27 %DEC(V: 15: 3) of '-3.9' [-3.900]
     C                   EVAL      V = '-3.9'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D27 [' + R + ']'
     C     M             DSPLY
      * D28 %DEC(V: 15: 3) of '2.5' [2.500]
     C                   EVAL      V = '2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D28 [' + R + ']'
     C     M             DSPLY
      * D29 %DEC(V: 15: 3) of '-2.5' [-2.500]
     C                   EVAL      V = '-2.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D29 [' + R + ']'
     C     M             DSPLY
      * D30 %DEC(V: 15: 3) of '2,5 -' [-2.500]
     C                   EVAL      V = '2,5 -'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D30 [' + R + ']'
     C     M             DSPLY
      * D31 %DEC(V: 15: 3) of '.' [E105]
     C                   EVAL      V = '.'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D31 [' + R + ']'
     C     M             DSPLY
      * D32 %DEC(V: 15: 3) of '-' [E105]
     C                   EVAL      V = '-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D32 [' + R + ']'
     C     M             DSPLY
      * D33 %DEC(V: 15: 3) of '+' [E105]
     C                   EVAL      V = '+'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D33 [' + R + ']'
     C     M             DSPLY
      * D34 %DEC(V: 15: 3) of '- ' [E105]
     C                   EVAL      V = '- '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D34 [' + R + ']'
     C     M             DSPLY
      * D35 %DEC(V: 15: 3) of '--7' [E105]
     C                   EVAL      V = '--7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D35 [' + R + ']'
     C     M             DSPLY
      * D36 %DEC(V: 15: 3) of '-7-' [E105]
     C                   EVAL      V = '-7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D36 [' + R + ']'
     C     M             DSPLY
      * D37 %DEC(V: 15: 3) of '+-7' [E105]
     C                   EVAL      V = '+-7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D37 [' + R + ']'
     C     M             DSPLY
      * D38 %DEC(V: 15: 3) of '-+7' [E105]
     C                   EVAL      V = '-+7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D38 [' + R + ']'
     C     M             DSPLY
      * D39 %DEC(V: 15: 3) of '+7-' [E105]
     C                   EVAL      V = '+7-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D39 [' + R + ']'
     C     M             DSPLY
      * D40 %DEC(V: 15: 3) of '1 2' [12.000]
     C                   EVAL      V = '1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D40 [' + R + ']'
     C     M             DSPLY
      * D41 %DEC(V: 15: 3) of '1 .5' [1.500]
     C                   EVAL      V = '1 .5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D41 [' + R + ']'
     C     M             DSPLY
      * D42 %DEC(V: 15: 3) of '1. 5' [1.500]
     C                   EVAL      V = '1. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D42 [' + R + ']'
     C     M             DSPLY
      * D43 %DEC(V: 15: 3) of '1.2.3' [E105]
     C                   EVAL      V = '1.2.3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D43 [' + R + ']'
     C     M             DSPLY
      * D44 %DEC(V: 15: 3) of '1,2,3' [E105]
     C                   EVAL      V = '1,2,3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D44 [' + R + ']'
     C     M             DSPLY
      * D45 %DEC(V: 15: 3) of '1,234.5' [E105]
     C                   EVAL      V = '1,234.5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D45 [' + R + ']'
     C     M             DSPLY
      * D46 %DEC(V: 15: 3) of '1.234,5' [E105]
     C                   EVAL      V = '1.234,5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D46 [' + R + ']'
     C     M             DSPLY
      * D48 %DEC(V: 15: 3) of '5$' [E105]
     C                   EVAL      V = '5$'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D48 [' + R + ']'
     C     M             DSPLY
      * D49 %DEC(V: 15: 3) of '1e3' [E105]
     C                   EVAL      V = '1e3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D49 [' + R + ']'
     C     M             DSPLY
      * D50 %DEC(V: 15: 3) of '1E3' [E105]
     C                   EVAL      V = '1E3'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D50 [' + R + ']'
     C     M             DSPLY
      * D51 %DEC(V: 15: 3) of '45CR' [E105]
     C                   EVAL      V = '45CR'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D51 [' + R + ']'
     C     M             DSPLY
      * D52 %DEC(V: 15: 3) of 'CR45' [E105]
     C                   EVAL      V = 'CR45'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D52 [' + R + ']'
     C     M             DSPLY
      * D53 %DEC(V: 15: 3) of '1a' [E105]
     C                   EVAL      V = '1a'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D53 [' + R + ']'
     C     M             DSPLY
      * D54 %DEC(V: 15: 3) of '(5)' [E105]
     C                   EVAL      V = '(5)'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D54 [' + R + ']'
     C     M             DSPLY
      * D55 %DEC(V: 15: 3) of '0x1' [E105]
     C                   EVAL      V = '0x1'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D55 [' + R + ']'
     C     M             DSPLY
      * D56 %DEC(V: 15: 3) of '00012' [12.000]
     C                   EVAL      V = '00012'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D56 [' + R + ']'
     C     M             DSPLY
      * D57 %DEC(V: 15: 3) of '-0' [.000]
     C                   EVAL      V = '-0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D57 [' + R + ']'
     C     M             DSPLY
      * D58 %DEC(V: 15: 3) of '0-' [.000]
     C                   EVAL      V = '0-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D58 [' + R + ']'
     C     M             DSPLY
      * D59 %DEC(V: 15: 3) of '- 0' [.000]
     C                   EVAL      V = '- 0'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D59 [' + R + ']'
     C     M             DSPLY
      * D60 %DEC(V: 15: 3) of '' [E105]
     C                   EVAL      V = ''
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D60 [' + R + ']'
     C     M             DSPLY
      * D61 %DEC(V: 15: 3) of '   ' [E105]
     C                   EVAL      V = '   '
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D61 [' + R + ']'
     C     M             DSPLY
      * D62 %DEC(V: 15: 3) of '*5' [E105]
     C                   EVAL      V = '*5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D62 [' + R + ']'
     C     M             DSPLY
      * D63 %DEC(V: 15: 3) of '5%' [E105]
     C                   EVAL      V = '5%'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D63 [' + R + ']'
     C     M             DSPLY
      * D64 %DEC(V: 15: 3) of '- 1 2' [-12.000]
     C                   EVAL      V = '- 1 2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D64 [' + R + ']'
     C     M             DSPLY
      * D65 %DEC(V: 15: 3) of '1-2' [E105]
     C                   EVAL      V = '1-2'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D65 [' + R + ']'
     C     M             DSPLY
      * D66 %DEC(V: 15: 3) of '. 5' [.500]
     C                   EVAL      V = '. 5'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D66 [' + R + ']'
     C     M             DSPLY
      * D67 %DEC(V: 15: 3) of '12 34-' [-1234.000]
     C                   EVAL      V = '12 34-'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D67 [' + R + ']'
     C     M             DSPLY
      * D68 %DEC(V: 15: 3) of '999999999' [999999999.000]
     C                   EVAL      V = '999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D68 [' + R + ']'
     C     M             DSPLY
      * D69 %DEC(V: 15: 3) of '1234567890123' [EOTHER]
     C                   EVAL      V = '1234567890123'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D69 [' + R + ']'
     C     M             DSPLY
      * D70 %DEC(V: 15: 3) of '0000000000000007' [7.000]
     C                   EVAL      V = '0000000000000007'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 15: 3))
     C                   ON-ERROR  105
     C                   EVAL      R = 'E105'
     C                   ON-ERROR
     C                   EVAL      R = 'EOTHER'
     C                   ENDMON
     C                   EVAL      M = 'D70 [' + R + ']'
     C     M             DSPLY
     C                   SETON                                        LR
