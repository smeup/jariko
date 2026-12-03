      * Data structure as host variable (checked on IBM i with RPGPROOF12)
     D MSG             S             60A
     D KEY             S              5A
     D REC             DS
     D  FA                            5A
     D  FB                           10I 0
     D  FC                            3A
     D Q               DS                  QUALIFIED
     D  QA                            5A
     D  QB                           10I 0
     D  QC                            3A

     C                   EVAL      FA = 'AAAAA'
     C                   EVAL      FB = 125
     C                   EVAL      FC = 'CCC'
     C/EXEC SQL
     C+ INSERT INTO SQLEMB11T VALUES(:REC)
     C/END-EXEC
     C                   EVAL      MSG = 'INS ' + %CHAR(SQLCODE)
     C     MSG           DSPLY

     C                   EVAL      Q.QA = 'BBBBB'
     C                   EVAL      Q.QB = 7
     C                   EVAL      Q.QC = 'DDD'
     C/EXEC SQL
     C+ INSERT INTO SQLEMB11T VALUES(:Q)
     C/END-EXEC
     C                   EVAL      MSG = 'INSQ ' + %CHAR(SQLCODE)
     C     MSG           DSPLY

     C                   CLEAR                   REC
     C/EXEC SQL
     C+ SELECT * INTO :REC FROM SQLEMB11T WHERE A = 'AAAAA'
     C/END-EXEC
     C                   EVAL      MSG = 'SEL ' + %CHAR(SQLCODE) + ' ' + FA
     C                             + ' ' + %CHAR(FB) + ' ' + FC
     C     MSG           DSPLY

     C                   EVAL      FA = 'NEWAA'
     C                   EVAL      FB = 99
     C                   EVAL      FC = 'ZZZ'
     C                   EVAL      KEY = 'AAAAA'
     C/EXEC SQL
     C+ UPDATE SQLEMB11T SET ROW = :REC WHERE A = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'UPD ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   EVAL      Q.QA = 'EEEEE'
     C                   EVAL      Q.QB = 8
     C                   EVAL      Q.QC = 'FFF'
     C                   EVAL      KEY = 'BBBBB'
     C/EXEC SQL
     C+ UPDATE SQLEMB11T X SET ROW = :Q WHERE X.A = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'UPDQ ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   CLEAR                   REC
     C/EXEC SQL
     C+ SELECT * INTO :REC FROM SQLEMB11T WHERE A = 'NEWAA'
     C/END-EXEC
     C                   EVAL      MSG = 'AFTER ' + FA + ' ' + %CHAR(FB)
     C                             + ' ' + FC
     C     MSG           DSPLY
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR SELECT * FROM SQLEMB11T ORDER BY B
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   CLEAR                   Q
     C/EXEC SQL
     C+ FETCH C1 INTO :Q
     C/END-EXEC
     C                   EVAL      MSG = 'FET ' + %CHAR(SQLCODE) + ' ' + Q.QA
     C                             + ' ' + %CHAR(Q.QB) + ' ' + Q.QC
     C     MSG           DSPLY
     C/EXEC SQL
     C+ CLOSE C1
     C/END-EXEC
     C                   SETON                                          LR
