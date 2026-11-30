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

     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(SQLCODE)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + SQLSTATE
     C     MSG           DSPLY
     C                   ENDSR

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

     C     SELNONE       BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB01T WHERE UTE = :MISSING
     C/END-EXEC
     C                   EVAL      MSG = 'SELNONE'
     C                   EXSR      SHOW
     C                   ENDSR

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

     C     UPDNONE       BEGSR
     C/EXEC SQL
     C+ UPDATE SQLEMB01T SET CON = 'X' WHERE UTE = :MISSING
     C/END-EXEC
     C                   EVAL      MSG = 'UPDNONE'
     C                   EXSR      SHOW
     C                   ENDSR

     C     DUP           BEGSR
     C/EXEC SQL
     C+ INSERT INTO SQLEMB01T (UTE, CON, NUM) VALUES (:KEY, 'DUP', 0)
     C/END-EXEC
     C                   EVAL      MSG = 'DUP'
     C                   EXSR      SHOW
     C                   ENDSR

     C     MANY          BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB01T
     C/END-EXEC
     C                   EVAL      MSG = 'MANY'
     C                   EXSR      SHOW
     C                   ENDSR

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

     C     NOTABLE       BEGSR
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM NOSUCHTABLE WHERE UTE = :KEY
     C/END-EXEC
     C                   EVAL      MSG = 'NOTABLE'
     C                   EXSR      SHOW
     C                   ENDSR
