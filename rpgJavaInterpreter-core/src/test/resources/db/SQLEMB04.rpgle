      * Host variable types, NULLs, data structure fields, indicator
      * variables, errors, transactions and a call to another program. Run by
      * EmbeddedSqlTestBase.typesNullsDataStructuresErrorsAndNestedPrograms.
      * See SQLEMB01.rpgle for notes on reading RPG.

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

      * Appends SQLCODE to MSG and displays it.
     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   ENDSR

      * INTO targets which are fields of a data structure (MYDS, a group of
      * variables).
     C     DSFIELDS      BEGSR
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :DSA, :DSN FROM SQLEMB04T WHERE UTE = 'A'
     C/END-EXEC
     C                   EVAL      MSG = 'DS ' + %TRIM(DSA)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(DSN)
     C                   EXSR      SHOW
     C                   ENDSR

      * NULL columns read without an indicator variable: the targets get
      * blanks and zero, they are not left untouched. This is deliberately
      * lenient; DB2 would return SQLCODE -305.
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

      * Aggregate function.
     C     COUNT         BEGSR
     C/EXEC SQL
     C+ SELECT COUNT(*) INTO :CNT FROM SQLEMB04T
     C/END-EXEC
     C                   EVAL      MSG = 'COUNT ' + %CHAR(CNT)
     C                   EXSR      SHOW
     C                   ENDSR

      * Packed decimal (9P 2) and integer (10I 0) host variables, as bind
      * parameters and as INTO targets.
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

      * A host variable which is not declared: -206. PREPARE of a statement on
      * a missing table: -204. PREPARE of invalid SQL: -104. The database
      * validates the statement at PREPARE time, not at EXECUTE.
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

      * COMMIT and ROLLBACK.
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

      * Indicator variables, written :VAR:IND. Reading: IND is -1 if the
      * column is NULL (VAR is left as it was) and 0 otherwise. Writing: an
      * IND below 0 sends NULL.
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

      * Cursors belong to the program which declares them. The called program
      * (SQLEMB05) has its own C1: the caller's C1 keeps its position.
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
      * CALL runs another RPG program (SQLEMB05.rpgle) in the same execution
      * context.
     C                   CALL      'SQLEMB05'
     C/EXEC SQL
     C+ FETCH C1 INTO :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'OUTER2 ' + %TRIM(XCON)
     C                   EXSR      SHOW
     C                   ENDSR
