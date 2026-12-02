      * Embedded SQL: single statements (INSERT, SELECT INTO, UPDATE, DELETE)
      * and the SQLCODE each one leaves. Run by
      * EmbeddedSqlTestBase.insertSelectUpdateDelete, on HSQLDB and on
      * PostgreSQL.
      *
      * RPG notes for readers who know Java:
      * - fixed format: the column decides what a line means. A '*' in column
      *   7 starts a comment, like this one
      * - "D" lines declare variables. S = standalone variable, 10A = string
      *   of 10 chars, 7S 2 = number of 7 digits with 2 decimals, 9P 2 =
      *   packed decimal, 10I 0 = integer, INZ(x) = initial value, DS = data
      *   structure (a group of variables, like a struct)
      * - "C" lines are code. EVAL is an assignment, EXSR calls a subroutine
      *   (BEGSR..ENDSR, like a private method without parameters), CALL runs
      *   another RPG program, DSPLY writes a line to the output which the
      *   Java test asserts on, SETON LR ends the program
      * - C/EXEC SQL ... C/END-EXEC encloses one embedded SQL statement; "C+"
      *   lines continue it. :NAME is a host variable: an RPG variable used as
      *   a bind parameter or as the target of INTO
      * - after every SQL statement RPG sets SQLCODE (0 = ok, 100 = no (more)
      *   rows, negative = error) and SQLSTATE (the standard 5 characters)
      * - %TRIM and %CHAR are built-in functions, + concatenates strings

     D MSG             S             50A
     D XCON            S             10A
     D XNUM            S              7S 2
     D KEY             S             10A   INZ('U1')
     D KEY2            S             10A   INZ('U2')
     D MISSING         S             10A   INZ('ZZ')
     D VAL             S              7S 2 INZ(12.5)

     C                   EXSR      INS
     C                   EXSR      SEL
     C                   EXSR      SELNONE
     C                   EXSR      UPD
     C                   EXSR      UPDNONE
     C                   EXSR      DUP
     C                   EXSR      MANY
     C                   EXSR      DEL
     C                   EXSR      NOTABLE
     C                   SETON                                          LR

      * Appends SQLCODE and SQLSTATE to MSG and displays it. Every scenario
      * ends with it: the test asserts these lines.
     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + SQLSTATE
     C     MSG           DSPLY
     C                   ENDSR

      * INSERT with host variables: :KEY and :VAL are bound as parameters. Two
      * rows (U1, U2) are created for the scenarios which follow.
     C     INS           BEGSR
     C/EXEC SQL
     C+ INSERT INTO SQLEMB01T (UTE, CON, NUM) VALUES (:KEY, 'CON1', :VAL)
     C/END-EXEC
     C                   EVAL      MSG = 'INS'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ INSERT INTO SQLEMB01T (UTE, CON, NUM) VALUES (:KEY2, 'CON2', 0)
     C/END-EXEC
     C                   ENDSR

      * SELECT INTO reads one row into XCON and XNUM. SQLCODE 0.
     C     SEL           BEGSR
     C                   EVAL      XCON = *BLANKS
     C                   EVAL      XNUM = 0
     C/EXEC SQL
     C+ SELECT CON, NUM INTO :XCON, :XNUM FROM SQLEMB01T WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'SEL ' + %TRIM(XCON)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(XNUM)
     C                   EXSR      SHOW
     C                   ENDSR

      * No row matches: SQLCODE 100, the variables are not assigned.
     C     SELNONE       BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB01T WHERE UTE = :MISSING
     C/END-EXEC
     C                   EVAL      MSG = 'SELNONE'
     C                   EXSR      SHOW
     C                   ENDSR

      * UPDATE of one row, then a SELECT to check the new value.
     C     UPD           BEGSR
     C/EXEC SQL
     C+ UPDATE SQLEMB01T SET CON = 'NEW' WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'UPD'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB01T WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'AFTER ' + %TRIM(XCON)
     C                   EXSR      SHOW
     C                   ENDSR

      * UPDATE which matches no row: SQLCODE 100.
     C     UPDNONE       BEGSR
     C/EXEC SQL
     C+ UPDATE SQLEMB01T SET CON = 'X' WHERE UTE = :MISSING
     C/END-EXEC
     C                   EVAL      MSG = 'UPDNONE'
     C                   EXSR      SHOW
     C                   ENDSR

      * INSERT of an existing primary key: SQLCODE -803 (SQLSTATE 23505).
     C     DUP           BEGSR
     C/EXEC SQL
     C+ INSERT INTO SQLEMB01T (UTE, CON, NUM) VALUES (:KEY, 'DUP', 0)
     C/END-EXEC
     C                   EVAL      MSG = 'DUP'
     C                   EXSR      SHOW
     C                   ENDSR

      * SELECT INTO with two matching rows: SQLCODE -811.
     C     MANY          BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB01T
     C/END-EXEC
     C                   EVAL      MSG = 'MANY'
     C                   EXSR      SHOW
     C                   ENDSR

      * DELETE twice: the first removes the row (0), the second finds none
      * (100).
     C     DEL           BEGSR
     C/EXEC SQL
     C+ DELETE FROM SQLEMB01T WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'DEL'
     C                   EXSR      SHOW
     C/EXEC SQL
     C+ DELETE FROM SQLEMB01T WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'DELNONE'
     C                   EXSR      SHOW
     C                   ENDSR

      * Table which does not exist: SQLCODE -204.
     C     NOTABLE       BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM NOSUCHTABLE WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'NOTABLE'
     C                   EXSR      SHOW
     C                   ENDSR
