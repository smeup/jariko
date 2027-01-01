      * jariko #997: reading a numeric subfield whose bytes are not a number is
      * a decimal data error, status 907. Every line run on IBM i (V7R5).
      * Run by: evaluation/Ibmi997Test
      * RPG notes: fixed format; D lines declare, C lines are code. Z5 and P3
      * overlay the characters of S5, so EVAL S5 sets their bytes. Each byte of
      * a zoned number has a digit in its low half, the zone of the last one is
      * the sign. MONITOR runs the next lines and jumps to ON-ERROR 907 on a
      * decimal data error. DSPLY is the output the test asserts on, SETON LR
      * ends the program.
     D REC             DS
     D  S5                            5
     D  Z5                            5  0 OVERLAY(S5:1)
     D P               DS
     D  S3                            3
     D  P5                            5P 0 OVERLAY(S3:1)
     D ARR             DS
     D  SA                           10
     D  ZA                            5  0 DIM(2) OVERLAY(SA:1)
     D N               S             10  0
     D T5              S              5  0
     D T10             S             10
     D X               S             20
     D M               S             52
      * Z01A: gives 1234
     C                   EVAL      S5 = '01234'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z01A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z02A: gives -1331
     C                   EVAL      S5 = '0133J'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z02A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03A: gives 1134
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z05A: gives ERR907
     C                   EVAL      S5 = '1234 '
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z05A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z06A: gives 1234
     C                   EVAL      S5 = ' 1234'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z06A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z07A: gives 12045
     C                   EVAL      S5 = '12 45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z07A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z08A: gives 12345
     C                   EVAL      S5 = 'ABCDE'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z08A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z09A: gives ERR907
     C                   EVAL      S5 = 'abcde'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z09A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10A: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z19A: gives ERR907
     C                   EVAL      S5 = '12   '
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z19A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03C: gives 1134
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      X = %CHAR(Z5)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03C [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03I: gives ne0
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   IF        Z5 = 0
     C                   EVAL      X = 'eq0'
     C                   ELSE
     C                   EVAL      X = 'ne0'
     C                   ENDIF
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03I [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03S: gives 1135
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5 + 1
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03S [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03Z: gives 1134
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   Z-ADD     Z5            N
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03Z [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03Y: gives 1134
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      T5 = Z5
     C                   EVAL      X = %CHAR(T5)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03Y [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z03M: gives      01134
     C                   EVAL      S5 = '01J34'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      T10 = *BLANKS
     C                   MOVE      Z5            T10
     C                   EVAL      X = T10
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z03M [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10C: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      X = %CHAR(Z5)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10C [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10I: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   IF        Z5 = 0
     C                   EVAL      X = 'eq0'
     C                   ELSE
     C                   EVAL      X = 'ne0'
     C                   ENDIF
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10I [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10S: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5 + 1
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10S [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10Z: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   Z-ADD     Z5            N
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10Z [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10Y: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      T5 = Z5
     C                   EVAL      X = %CHAR(T5)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10Y [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z10M: gives ERR907
     C                   EVAL      S5 = '12.45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      T10 = *BLANKS
     C                   MOVE      Z5            T10
     C                   EVAL      X = T10
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z10M [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z20A: gives 12345
     C                   EVAL      S5 = '1234v'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z20A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z21A: gives 12342
     C                   EVAL      S5 = '1234S'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z21A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * Z22A: gives 12545
     C                   EVAL      S5 = '12v45'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = Z5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ON-ERROR
     C                   EVAL      X = 'ERRX'
     C                   ENDMON
     C                   EVAL      M = 'Z22A [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * P11: a packed field over characters gives ERR907
     C                   EVAL      S3 = 'ABC'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = P5
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'P11 [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * A1: an array element with trailing blanks gives ERR907
     C                   EVAL      SA = '12   34567'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = ZA(1)
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'A1 [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * A2: the other element gives 34567
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = ZA(2)
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'A2 [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * A3: %XFOOT of the array gives ERR907
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = %XFOOT(ZA)
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'A3 [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * A4: a good element gives 1234
     C                   EVAL      SA = '0123456789'
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = ZA(1)
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'A4 [' + %TRIMR(X) + ']'
     C     M             DSPLY
      * A5: %XFOOT gives 58023
     C                   EVAL      X = *BLANKS
     C                   MONITOR
     C                   EVAL      N = %XFOOT(ZA)
     C                   EVAL      X = %CHAR(N)
     C                   ON-ERROR  907
     C                   EVAL      X = 'ERR907'
     C                   ENDMON
     C                   EVAL      M = 'A5 [' + %TRIMR(X) + ']'
     C     M             DSPLY
     C                   SETON                                        LR
