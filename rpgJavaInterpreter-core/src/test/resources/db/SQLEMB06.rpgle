      * SQL forms found in real programs: COMMIT before any other statement,
      * SELECT INTO on many rows, WITH ... SELECT INTO, VALUES ... INTO, a
      * FROM inside a function, and an unsupported SET. Run by EmbeddedSqlTest
      * Base.valuesWithFirstRowOnTooManyRowsCommitFirstAndSetHost.
      * See SQLEMB01.rpgle for notes on reading RPG.

     D MSG             S             60A
     D XV              S             10A
     D XN              S              9S 0
     D XD              S              9S 0

      * Appends SQLCODE to MSG and displays it.
     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   ENDSR

      * COMMIT as the very first statement: no connection has been used yet,
      * there is nothing to commit and SQLCODE is 0.
     C/EXEC SQL
     C+ COMMIT
     C/END-EXEC
     C                   EVAL      MSG = 'COMMITFIRST'
     C                   EXSR      SHOW

      * Two rows for the statements which follow.
     C/EXEC SQL
     C+ INSERT INTO SQLEMB06T VALUES ('A', 'ONE')
     C/END-EXEC
     C/EXEC SQL
     C+ INSERT INTO SQLEMB06T VALUES ('B', 'TWO')
     C/END-EXEC

     C                   EVAL      XV = *BLANKS
      * Two rows match: SQLCODE -811, but the first row (ONE) is assigned, as
      * DB2 does.
     C/EXEC SQL
     C+ SELECT V INTO :XV FROM SQLEMB06T ORDER BY K
     C/END-EXEC
     C                   EVAL      MSG = 'MANY ' + %TRIM(XV)
     C                   EXSR      SHOW

     C                   EVAL      XV = *BLANKS
      * Common table expression (WITH) followed by SELECT INTO.
     C/EXEC SQL
     C+ WITH X AS (SELECT V FROM SQLEMB06T WHERE K = 'B')
     C+ SELECT V INTO :XV FROM X
     C/END-EXEC
     C                   EVAL      MSG = 'WITH ' + %TRIM(XV)
     C                   EXSR      SHOW

     C                   EVAL      XN = 0
      * VALUES ... INTO computes a value without a table (a common DB2 idiom).
     C/EXEC SQL
     C+ VALUES (7) INTO :XN
     C/END-EXEC
     C                   EVAL      MSG = 'VALUES ' + %CHAR(XN)
     C                   EXSR      SHOW

     C                   EVAL      XD = 0
      * The FROM inside EXTRACT(...) does not name a table: it must not be
      * taken for the table of the statement.
     C/EXEC SQL
     C+ SELECT EXTRACT(YEAR FROM DATE '2020-03-04') INTO :XD
     C+ FROM SQLEMB06T WHERE K = 'A'
     C/END-EXEC
     C                   EVAL      MSG = 'EXTRACT ' + %CHAR(XD)
     C                   EXSR      SHOW

      * Assigning a host variable with SET is not supported: SQLCODE -84.
     C/EXEC SQL
     C+ SET :XN = 1
     C/END-EXEC
     C                   EVAL      MSG = 'SETHOST'
     C                   EXSR      SHOW
     C                   SETON                                          LR
