      * Checks CHAIN, SETLL, SETGT, READ, READE, READP and READPE run
      * natively (by the file layer of the old runtime, without the old
      * statement loop) give what the old runtime gives: found and not
      * found, %FOUND, %EOF, %EQUAL, resulting indicators, the record
      * fields after a key not found or the end of the file, and KLIST
      * keys whose fields the program has just changed. No statement is
      * in a loop: the record fields are held natively (see NATIVE458).
      * Run by NativeFileDBTest.fileStatements on table NATF457 with the
      * records (KY1TST, KY2TST, DESTST): ABA 1 ABA1, ABC 1 ABC1,
      * ABC 12 ABC12, XYZ 1 XYZ1, keyed by KY1TST, KY2TST.
      * RPG notes: fixed format, F = file declaration (E = its fields
      * come from the database: KY1TST, KY2TST, DESTST become variables
      * of the program, K = keyed), D = declarations, C = code,
      * KLIST/KFLD = a key made of the fields named, factor 1 of a file
      * operation = its key, the number in columns 71-76 = an indicator
      * the operation sets (CHAIN 71-72: not found; SETLL 75-76: a
      * record with that key exists; READx 75-76: end of file), *INnn =
      * that indicator, DSPLY = the output the test asserts on,
      * SETON LR = end of program.
     FNATF457   IF   E           K DISK
     D K1              S              5
     D MSG             S             60
      * Full key (two record fields) and partial key (a variable)
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C     PKEY          KLIST
     C                   KFLD                    K1
      * 1. CHAIN found, its key fields just set natively.
      * Expected: "110 ABC12 ABC12" (%FOUND, %FOUND(NATF457) and the not
      * found indicator 50, then the key fields and DESTST)
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 12
     C     KEY           CHAIN     NATF457                            50
     C                   EXSR      SHOW
      * 2. CHAIN not found: the record fields keep their values, KY2TST
      * the 99 of the key. Expected: "001 ABC99 KEPT"
     C                   EVAL      DESTST = 'KEPT'
     C                   EVAL      KY2TST = 99
     C     KEY           CHAIN     NATF457                            50
     C                   EXSR      SHOW
      * 3. CHAIN with a single value as the key (the first key field).
      * Expected: "110 XYZ1 XYZ1"
     C                   EVAL      K1 = 'XYZ'
     C     K1            CHAIN     NATF457                            50
     C                   EXSR      SHOW
      * 4. SETLL on the partial key ABC with the EQ indicator 51, then
      * READE three times: ABC1, ABC12, then the end of the records with
      * key ABC (indicator 52 on, %EOF on, the fields of ABC12 kept).
      * Expected: "4 111" (*IN51, %EQUAL, %FOUND), then (%EOF, *IN52, the
      * key fields, DESTST) "00 ABC1 ABC1", "00 ABC12 ABC12",
      * "11 ABC12 ABC12"
     C                   EVAL      K1 = 'ABC'
     C     PKEY          SETLL     NATF457                                51
     C                   EVAL      MSG = '4 ' + %CHAR(*IN51) + %CHAR(%EQUAL)
     C                   EVAL      MSG = %TRIM(MSG) + %CHAR(%FOUND)
     C                   DSPLY                   MSG
     C     PKEY          READE     NATF457                                52
     C                   EXSR      SHOWEOF
     C     PKEY          READE     NATF457                                52
     C                   EXSR      SHOWEOF
     C     PKEY          READE     NATF457                                52
     C                   EXSR      SHOWEOF
      * 5. SETLL on XYZ, then READ twice: XYZ1, then the end of the file
      * (reload allows a READ only after a SETLL, SETGT, CHAIN or a READ).
      * Expected: "00 XYZ1 XYZ1", "11 XYZ1 XYZ1"
     C                   EVAL      K1 = 'XYZ'
     C     PKEY          SETLL     NATF457
     C                   READ      NATF457                                52
     C                   EXSR      SHOWEOF
     C                   READ      NATF457                                52
     C                   EXSR      SHOWEOF
      * 6. SETGT after ABC 1, then READP: ABC1. Expected: "00 ABC1 ABC1"
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 1
     C     KEY           SETGT     NATF457
     C                   READP     NATF457                                52
     C                   EXSR      SHOWEOF
      * SETGT after the key ABC, then READPE on ABC three times: ABC12,
      * ABC1, then the beginning of the records with key ABC (52 on).
      * Expected: "00 ABC12 ABC12", "00 ABC1 ABC1", "11 ABC1 ABC1"
     C                   EVAL      K1 = 'ABC'
     C     PKEY          SETGT     NATF457
     C     PKEY          READPE    NATF457                                52
     C                   EXSR      SHOWEOF
     C     PKEY          READPE    NATF457                                52
     C                   EXSR      SHOWEOF
     C     PKEY          READPE    NATF457                                52
     C                   EXSR      SHOWEOF
      * 7. CLOSE, then CHAIN on the key of case 1: the cache of CHAIN
      * (ChainCacheFlag, on by default) answers it, found, although the
      * file is closed (IBM i fails: an old runtime bug, kept); OPEN.
      * Expected: "110 ABC12 ABC12"
     C                   CLOSE     NATF457
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 12
     C     KEY           CHAIN     NATF457                            50
     C                   EXSR      SHOW
     C                   OPEN      NATF457
     C                   SETON                                        LR
      * SHOW: %FOUND, %FOUND(NATF457), *IN50, the key fields, DESTST
     C     SHOW          BEGSR
     C                   EVAL      MSG = %CHAR(%FOUND) + %CHAR(%FOUND(NATF457))
     C                   EVAL      MSG = %TRIM(MSG)+%CHAR(*IN50)+' ' + KY1TST
     C                   EVAL      MSG = %TRIM(MSG) + %CHAR(KY2TST)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   ENDSR
      * SHOWEOF: %EOF, *IN52, the key fields, DESTST
     C     SHOWEOF       BEGSR
     C                   EVAL      MSG = %CHAR(%EOF)+%CHAR(*IN52)+' ' + KY1TST
     C                   EVAL      MSG = %TRIM(MSG) + %CHAR(KY2TST)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   ENDSR
