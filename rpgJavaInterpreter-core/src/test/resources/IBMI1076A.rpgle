     D S               S             20    VARYING INZ('  1234ab  ')
     D C               S             10    INZ('1234567890')
     D Z               S             10    VARYING
     D R               S             40    VARYING
     D P               S              5P 0 INZ(0)
     D N               S             10I 0
     D MSG             S             50
     C                   EVAL      MSG='01 TRIML ERR'
     C                   MONITOR
     C                   EVAL      R=%TRIML(S:%SUBST(C:1:P))
     C                   EVAL      MSG='01 TRIML ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='02 TRIMR ERR'
     C                   MONITOR
     C                   EVAL      R=%TRIMR(S:%SUBST(C:1:P))
     C                   EVAL      MSG='02 TRIMR ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='04 INT ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%INT(%SUBST(C:1:P))
     C                   EVAL      MSG='04 INT ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='05 INTH ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%INTH(%SUBST(C:1:P))
     C                   EVAL      MSG='05 INTH ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='06 DEC ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%DEC(%SUBST(C:1:P):5:0)
     C                   EVAL      MSG='06 DEC ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='07 REPLACE ERR'
     C                   MONITOR
     C                   EVAL      R=%REPLACE('xy':%SUBST(C:1:P))
     C                   EVAL      MSG='07 REPLACE ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='08 REPL 1 0 ERR'
     C                   MONITOR
     C                   EVAL      R=%REPLACE('xy':%SUBST(C:1:P):1:0)
     C                   EVAL      MSG='08 REPL 1 0 ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='09 REPL BY ERR'
     C                   MONITOR
     C                   EVAL      R=%REPLACE(%SUBST(C:1:P):C:2:3)
     C                   EVAL      MSG='09 REPL BY ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='10 SCAN EMPTY ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%SCAN(%SUBST(C:1:P):C)
     C                   EVAL      MSG='10 SCAN EMPTY ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='11 CHECK SRC ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%CHECK('1':%SUBST(C:1:P))
     C                   EVAL      MSG='11 CHECK SRC ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='13 XLATE SRC ERR'
     C                   MONITOR
     C                   EVAL      R=%XLATE('1':'2':%SUBST(C:1:P))
     C                   EVAL      MSG='13 XLATE SRC ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='14 SCAN BOTH ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%SCAN(%SUBST(C:1:P):Z)
     C                   EVAL      MSG='14 SCAN BOTH ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='16 CHECK CMP ERR'
     C                   MONITOR
     C                   EVAL      N=99
     C                   EVAL      N=%CHECK(%SUBST(C:1:P):C)
     C                   EVAL      MSG='16 CHECK CMP ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='21 INT BLANK ERR'
     C                   MONITOR
     C                   EVAL      N=%INT('  ')
     C                   EVAL      MSG='21 INT BLANK ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='22 INT ABC ERR'
     C                   MONITOR
     C                   EVAL      N=%INT('abc')
     C                   EVAL      MSG='22 INT ABC ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='23 INTH ABC ERR'
     C                   MONITOR
     C                   EVAL      N=%INTH('abc')
     C                   EVAL      MSG='23 INTH ABC ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='24 INTH BLANK ERR'
     C                   MONITOR
     C                   EVAL      N=%INTH('  ')
     C                   EVAL      MSG='24 INTH BLANK ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='25 INTH 1.5 ERR'
     C                   MONITOR
     C                   EVAL      N=%INTH(' 1.5 ')
     C                   EVAL      MSG='25 INTH 1.5 ['+%CHAR(N)+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      MSG='26 REPL SHORT ERR'
     C                   MONITOR
     C                   EVAL      R=%REPLACE('xyz':'a')
     C                   EVAL      MSG='26 REPL SHORT ['+R+']'
     C                   ON-ERROR
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
