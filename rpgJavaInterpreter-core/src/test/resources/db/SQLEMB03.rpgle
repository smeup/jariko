      * Dynamic SQL and cursors: PREPARE, OPEN, FETCH in all directions,
      * CLOSE, EXECUTE with parameters, EXECUTE IMMEDIATE. Run by
      * EmbeddedSqlTestBase.cursorsAndDynamicSql.
      * See SQLEMB01.rpgle for notes on reading RPG. A cursor is like a JDBC
      * ResultSet; PREPARE is like Connection.prepareStatement.

     D MSG             S             60A
     D §SQL            S            200A
     D XUTX            S             10A
     D XCON            S             10A
     D KEY             S             10A   INZ('B')
     D NEWCON          S             10A   INZ('UPDATED')
     D MISSING         S             10A   INZ('NONE')
     D N               S              3S 0 INZ(2)

      * DECLARE names a scrollable cursor over the statement S1, which is
      * prepared later. DECLARE does not talk to the database: it only
      * registers the cursor.
     C/EXEC SQL
     C+ DECLARE C1 SCROLL CURSOR FOR S1
     C/END-EXEC

     C                   EXSR      LOOPALL
     C                   EXSR      SCROLLS
     C                   EXSR      CLOSING
     C                   EXSR      USING
     C                   EXSR      IMMEDIATE
     C                   EXSR      LATEDECL
     C                   SETON                                          LR

      * Appends SQLCODE to MSG and displays it.
     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   ENDSR

      * Appends the fetched values (XUTX/XCON) to MSG and displays it.
     C     ROW           BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %TRIM(XUTX)
     C                   EVAL      MSG = %TRIM(MSG) + '/' + %TRIM(XCON)
     C                   EXSR      SHOW
     C                   ENDSR

      * The statement text is built in a variable (the name §SQL is legal in
      * RPG), PREPAREd as S1 and its cursor opened. A second OPEN gives -502
      * (already open). Then FETCH in a DOW loop (a while) until SQLCODE is
      * 100 (no more rows).
     C     LOOPALL       BEGSR
     C                   EVAL      §SQL = 'SELECT UTE, CON FROM SQLEMB03T '
     C                             +'ORDER BY UTE'
     C/EXEC SQL
     C+ PREPARE S1 FROM :§SQL
     C/END-EXEC
     C                   EVAL      MSG = 'PREPARE'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'OPEN'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'REOPEN'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ FETCH C1 INTO :XUTX, :XCON
     C/END-EXEC
1    C                   DOW       SQLCODE = 0
     C                   EVAL      MSG = 'NEXT'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ FETCH C1 INTO :XUTX, :XCON
     C/END-EXEC
1e   C                   ENDDO
     C                   EVAL      MSG = 'END'
     C                   EXSR      SHOW
     C                   ENDSR

      * Scrollable cursor: PRIOR, FIRST, LAST, ABSOLUTE n, RELATIVE n, BEFORE
      * and AFTER move the position. A move outside the result gives SQLCODE
      * 100.
     C     SCROLLS       BEGSR
     C/EXEC SQL
     C+ FETCH PRIOR FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'PRIOR'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ FETCH FIRST FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'FIRST'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ FETCH LAST FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'LAST'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ FETCH ABSOLUTE 2 FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'ABS2'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ FETCH RELATIVE :N FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'REL2'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ FETCH BEFORE FROM C1
     C/END-EXEC
     C                   EVAL      MSG = 'BEFORE'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ FETCH NEXT FROM C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'AFTERBEFORE'
     C                   EXSR      ROW
     C                   ENDSR

      * CLOSE twice, then FETCH on the closed cursor: -501 (cursor not open).
     C     CLOSING       BEGSR
     C/EXEC SQL
     C+ CLOSE C1
     C/END-EXEC
     C                   EVAL      MSG = 'CLOSE'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ CLOSE C1
     C/END-EXEC
     C                   EVAL      MSG = 'CLOSEAGAIN'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ FETCH C1 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'FETCHCLOSED'
     C                   EXSR      SHOW
     C                   ENDSR

      * PREPARE with ? markers and EXECUTE ... USING :a, :b to fill them, like
      * PreparedStatement.setXxx. The second EXECUTE matches no row (100).
      * EXECUTE of a name which was never prepared gives -518.
     C     USING         BEGSR
     C                   EVAL      §SQL = 'UPDATE SQLEMB03T SET CON = ? '
     C                             +'WHERE UTE = ?'
     C/EXEC SQL
     C+ PREPARE STMT FROM :§SQL
     C/END-EXEC
     C/EXEC SQL
     C+ EXECUTE STMT USING :NEWCON, :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'EXEC'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ EXECUTE STMT USING :NEWCON, :MISSING
     C/END-EXEC
     C                   EVAL      MSG = 'EXECBAD'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ EXECUTE NOSTMT
     C/END-EXEC
     C                   EVAL      MSG = 'EXECUNKNOWN'
     C                   EXSR      SHOW
     C                   ENDSR

      * EXECUTE IMMEDIATE prepares and executes in one step.
     C     IMMEDIATE     BEGSR
     C                   EVAL      §SQL = 'DELETE FROM SQLEMB03T '
     C                             +'WHERE UTE = ''C'''
     C/EXEC SQL
     C+ EXECUTE IMMEDIATE :§SQL
     C/END-EXEC
     C                   EVAL      MSG = 'IMMEDIATE'
     C                   EXSR      SHOW
     C                   ENDSR

      * C2 is opened before the DECLARE statement of C2 has run. This is legal
      * in RPG, where DECLARE is a compile-time declaration: the cursor is
      * found by looking at the program source.
     C     LATEDECL      BEGSR
     C/EXEC SQL
     C+ OPEN C2
     C/END-EXEC
     C                   EVAL      MSG = 'OPENC2'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ FETCH C2 INTO :XUTX, :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'C2'
     C                   EXSR      ROW
     C/EXEC SQL
     C+ CLOSE C2
     C/END-EXEC
     C/EXEC SQL
     C+ DECLARE C2 CURSOR FOR
     C+ SELECT UTE, CON FROM SQLEMB03T WHERE UTE = :KEY
     C/END-EXEC
     C                   ENDSR
