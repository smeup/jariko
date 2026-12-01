     D MSG             S             60A
     D XV              S             10A
     D XN              S              9S 0
     D XD              S              9S 0

     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   ENDSR

     C/EXEC SQL
     C+ COMMIT
     C/END-EXEC
     C                   EVAL      MSG = 'COMMITFIRST'
     C                   EXSR      SHOW

     C/EXEC SQL
     C+ INSERT INTO SQLEMB06T VALUES ('A', 'ONE')
     C/END-EXEC
     C/EXEC SQL
     C+ INSERT INTO SQLEMB06T VALUES ('B', 'TWO')
     C/END-EXEC

     C                   EVAL      XV = *BLANKS
     C/EXEC SQL
     C+ SELECT V INTO :XV FROM SQLEMB06T ORDER BY K
     C/END-EXEC
     C                   EVAL      MSG = 'MANY ' + %TRIM(XV)
     C                   EXSR      SHOW

     C                   EVAL      XV = *BLANKS
     C/EXEC SQL
     C+ WITH X AS (SELECT V FROM SQLEMB06T WHERE K = 'B')
     C+ SELECT V INTO :XV FROM X
     C/END-EXEC
     C                   EVAL      MSG = 'WITH ' + %TRIM(XV)
     C                   EXSR      SHOW

     C                   EVAL      XN = 0
     C/EXEC SQL
     C+ VALUES (7) INTO :XN
     C/END-EXEC
     C                   EVAL      MSG = 'VALUES ' + %CHAR(XN)
     C                   EXSR      SHOW

     C                   EVAL      XD = 0
     C/EXEC SQL
     C+ SELECT EXTRACT(YEAR FROM DATE '2020-03-04') INTO :XD
     C+ FROM SQLEMB06T WHERE K = 'A'
     C/END-EXEC
     C                   EVAL      MSG = 'EXTRACT ' + %CHAR(XD)
     C                   EXSR      SHOW

     C/EXEC SQL
     C+ SET :XN = 1
     C/END-EXEC
     C                   EVAL      MSG = 'SETHOST'
     C                   EXSR      SHOW
     C                   SETON                                          LR
