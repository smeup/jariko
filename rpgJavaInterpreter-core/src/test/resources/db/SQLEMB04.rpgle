     D MSG             S             60A
     D XCON            S             10A
     D XNUM            S              7S 2
     D CNT             S              9S 0
     D PK              S              9P 2 INZ(3.14)
     D PK2             S              9P 2
     D INTV            S             10I 0 INZ(42)
     D INTV2           S             10I 0
     D IND1            S              5I 0
     D IND2            S              5I 0
     D §SQL            S            200A
     D MYDS            DS
     D  DSA                          10A
     D  DSN                           7S 2

     C                   EXSR      DSFIELDS
     C                   EXSR      NULLS
     C                   EXSR      COUNT
     C                   EXSR      TYPES
     C                   EXSR      ERRORS
     C                   EXSR      TRANS
     C                   EXSR      INDIC
     C                   EXSR      NESTED
     C                   SETON                                          LR

     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   ENDSR

     C     DSFIELDS      BEGSR
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :DSA, :DSN FROM SQLEMB04T WHERE UTE = 'A'
     C/END-EXEC
     C                   EVAL      MSG = 'DS ' + %TRIM(DSA)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(DSN)
     C                   EXSR      SHOW
     C                   ENDSR

     C     NULLS         BEGSR
     C                   EVAL      XCON = 'X'
     C                   EVAL      XNUM = 9
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :XCON, :XNUM FROM SQLEMB04T WHERE UTE = 'N'
     C/END-EXEC
     C                   EVAL      MSG = 'NULL [' + %TRIM(XCON) + ']'
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(XNUM)
     C                   EXSR      SHOW
     C                   ENDSR

     C     COUNT         BEGSR
     C/EXEC SQL
     C+ SELECT COUNT(*) INTO :CNT FROM SQLEMB04T
     C/END-EXEC
     C                   EVAL      MSG = 'COUNT ' + %CHAR(CNT)
     C                   EXSR      SHOW
     C                   ENDSR

     C     TYPES         BEGSR
     C/EXEC SQL
     C+ INSERT INTO SQLEMB04T (UTE, CON, NUM, INT) VALUES
     C+ ('T', 'TYPES', :PK, :INTV)
     C/END-EXEC
     C/EXEC SQL
     C+ SELECT NUM, INT INTO :PK2, :INTV2 FROM SQLEMB04T WHERE UTE = 'T'
     C/END-EXEC
     C                   EVAL      MSG = 'TYPES ' + %CHAR(PK2)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(INTV2)
     C                   EXSR      SHOW
     C                   ENDSR

     C     ERRORS        BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :NOSUCH FROM SQLEMB04T
     C/END-EXEC
     C                   EVAL      MSG = 'NOHOSTVAR'
     C                   EXSR      SHOW
     C                   EVAL      §SQL = 'SELECT * FROM NOSUCHTABLE'
     C/EXEC SQL
     C+ PREPARE S9 FROM :§SQL
     C/END-EXEC
     C                   EVAL      MSG = 'PREPNOTABLE'
     C                   EXSR      SHOW
     C                   EVAL      §SQL = 'SELEC X FROM SQLEMB04T'
     C/EXEC SQL
     C+ PREPARE S9 FROM :§SQL
     C/END-EXEC
     C                   EVAL      MSG = 'PREPSYNTAX'
     C                   EXSR      SHOW
     C                   ENDSR

     C     TRANS         BEGSR
     C/EXEC SQL
     C+ COMMIT
     C/END-EXEC
     C                   EVAL      MSG = 'COMMIT'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ ROLLBACK
     C/END-EXEC
     C                   EVAL      MSG = 'ROLLBACK'
     C                   EXSR      SHOW
     C                   ENDSR

     C     INDIC         BEGSR
     C                   EVAL      XCON = 'KEEP'
     C                   EVAL      XNUM = 9
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :XCON:IND1, :XNUM:IND2
     C+ FROM SQLEMB04T WHERE UTE = 'N'
     C/END-EXEC
     C                   EVAL      MSG = 'IND ' + %TRIM(XCON)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(IND1)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(XNUM)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(IND2)
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :XCON:IND1, :XNUM:IND2
     C+ FROM SQLEMB04T WHERE UTE = 'A'
     C/END-EXEC
     C                   EVAL      MSG = 'IND2 ' + %TRIM(XCON)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(IND1)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(XNUM)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(IND2)
     C                   EXSR      SHOW
     C                   EVAL      IND1 = -1
     C/EXEC SQL
     C+ INSERT INTO SQLEMB04T (UTE, CON, NUM) VALUES ('I', :XCON:IND1, 5)
     C/END-EXEC
     C/EXEC SQL
     C+ SELECT COUNT(*) INTO :CNT FROM SQLEMB04T
     C+ WHERE UTE = 'I' AND CON IS NULL
     C/END-EXEC
     C                   EVAL      MSG = 'INDNULL ' + %CHAR(CNT)
     C                   EXSR      SHOW
     C                   ENDSR

     C     NESTED        BEGSR
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR
     C+ SELECT UTE FROM SQLEMB04T ORDER BY UTE
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C/EXEC SQL
     C+ FETCH C1 INTO :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'OUTER1 ' + %TRIM(XCON)
     C                   EXSR      SHOW
     C                   CALL      'SQLEMB05'
     C/EXEC SQL
     C+ FETCH C1 INTO :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'OUTER2 ' + %TRIM(XCON)
     C                   EXSR      SHOW
     C                   ENDSR
