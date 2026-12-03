      * DELETE ... WHERE CURRENT OF (checked on IBM i with RPGPROOF11)
     D MSG             S             60A
     D K               S             10I 0
     D CNT             S             10I 0
     D N               S             10I 0

     C/EXEC SQL
     C+ DECLARE CU CURSOR FOR SELECT K FROM SQLEMB10T FOR UPDATE
     C/END-EXEC
     C/EXEC SQL
     C+ DECLARE CR CURSOR FOR SELECT K FROM SQLEMB10T ORDER BY K FOR READ ONLY
     C/END-EXEC

     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CU
     C/END-EXEC
     C                   EVAL      MSG = 'NOTOPEN ' + %CHAR(SQLCODE)
     C     MSG           DSPLY

     C/EXEC SQL
     C+ OPEN CU
     C/END-EXEC
     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CU
     C/END-EXEC
     C                   EVAL      MSG = 'NOTPOS ' + %CHAR(SQLCODE)
     C     MSG           DSPLY

     C/EXEC SQL
     C+ FETCH CU INTO :K
     C/END-EXEC
     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CU
     C/END-EXEC
     C                   EVAL      MSG = 'DEL ' + %CHAR(K)
     C                             + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ SELECT COUNT(*) INTO :CNT FROM SQLEMB10T
     C/END-EXEC
     C                   EVAL      MSG = 'COUNT ' + %CHAR(CNT)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CU
     C/END-EXEC
     C                   EVAL      MSG = 'TWICE ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ FETCH CU INTO :K
     C/END-EXEC
     C                   EVAL      MSG = 'NEXT ' + %CHAR(K)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ CLOSE CU
     C/END-EXEC

     C/EXEC SQL
     C+ OPEN CR
     C/END-EXEC
     C/EXEC SQL
     C+ FETCH CR INTO :K
     C/END-EXEC
     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CR
     C/END-EXEC
     C                   EVAL      MSG = 'READONLY ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ CLOSE CR
     C/END-EXEC

     C/EXEC SQL
     C+ OPEN CU
     C/END-EXEC
     C                   EVAL      N = 0
     C                   DO        *HIVAL
     C/EXEC SQL
     C+ FETCH CU INTO :K
     C/END-EXEC
     C                   IF        SQLCODE <> 0
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      N = N + 1
     C/EXEC SQL
     C+ DELETE FROM SQLEMB10T WHERE CURRENT OF CU
     C/END-EXEC
     C                   ENDDO
     C/EXEC SQL
     C+ CLOSE CU
     C/END-EXEC
     C/EXEC SQL
     C+ SELECT COUNT(*) INTO :CNT FROM SQLEMB10T
     C/END-EXEC
     C                   EVAL      MSG = 'LOOP ' + %CHAR(N)
     C                             + ' ' + %CHAR(CNT)
     C     MSG           DSPLY
     C                   SETON                                          LR
