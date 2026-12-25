      * Checks file statements in loops on the fields that do not all
      * go straight into native variables: a timestamp (held by the
      * old runtime), an indicator field, a field over a
      * data structure (D69, with D69A over its first 3 characters), a
      * field two files share (DESTST: NATF457 and NATF469), and the
      * fields of a file with a prefix and a renamed record format
      * (X_KCH, X_KPK, X_FIX, X_ZON of NATF468). Run by
      * NativeFileDBTest.fieldsOfManyKindsInLoops on the tables NATF457
      * (see NATIVE457), NATF468 (see NATIVE468) and NATF469, created
      * again before each run, with the records (K69, TSP, FLG, D69,
      * DESTST), keyed by K69:
      *   A01 2024-02-29-13.45.30.123456 '1' 'DSA1' 'SHR-A'
      *   A02 1999-12-31-23.59.59.000000 '0' 'DSB2' 'SHR-B'
      * No date field: the old runtime cannot read one from a file
      * (it fails with "Converting String to DateType"); TSP is stored
      * as the RPG text of the timestamp, the only form it reads.
      * RPG notes: see NATIVE457 (F = file declaration, E = its fields
      * come from the database and become variables of the program,
      * K = keyed; RENAME(A:B) = the record format A is called B here,
      * PREFIX(X_) = each field of the file is called X_ + its name;
      * DS = a data structure, its subfields given by their positions;
      * KLIST/KFLD = a key made of the fields named; FLG is of type N,
      * an indicator, '1' = on; DSPLY = the output the test asserts on,
      * SETON LR = end of program).
     FNATF457   IF   E           K DISK
     FNATF469   IF   E           K DISK
     FNATF468   IF   E           K DISK    RENAME(NATF4R:NATF8R) PREFIX(X_)
     D DS1             DS
     D  D69                    1     10
     D  D69A                   1      3
     D N               S              3  0
     D I               S              3  0
     D MSG             S             80
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C     XKEY          KLIST
     C                   KFLD                    X_KCH
     C                   KFLD                    X_KPK
      * 1. READ of NATF469 in a loop: for each record its key, its
      * indicator, the start of its data structure field and the
      * shared field. Expected: "1 A01/1/DSA/SHR-A A02/0/DSB/SHR-B"
     C                   EVAL      MSG = '1'
     C                   READ      NATF469
     C                   DOW       NOT %EOF
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + K69 + '/'
     C                   IF        FLG
     C                   EVAL      MSG = %TRIM(MSG) + '1/'
     C                   ELSE
     C                   EVAL      MSG = %TRIM(MSG) + '0/'
     C                   ENDIF
     C                   EVAL      MSG = %TRIM(MSG) + D69A + '/' + DESTST
     C                   READ      NATF469
     C                   ENDDO
     C                   DSPLY                   MSG
      * 2. The timestamp of the last record read, then CHAIN of NATF457
      * in a loop on the keys ABC 1 (found) and ABC 2 (not found): the
      * shared DESTST gets ABC1 and keeps it. Expected:
      * "2 1999-12-31-23.59.59.000000 ABC1 ABC1"
     C                   EVAL      MSG = '2 ' + %CHAR(TSP)
     C                   FOR       I = 1 TO 2
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = I
     C     KEY           CHAIN     NATF457
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   ENDFOR
     C                   DSPLY                   MSG
      * 3. CHAIN of the prefixed file in a loop with a KLIST of its
      * prefixed fields: AAA 1.50, AAA 2.25 (found), AAA 3.00 (not
      * found: the fields keep the last record).
      * Expected: "3 FIX1/12.34 F2 X/-.05 F2 X/-.05"
     C                   EVAL      MSG = '3'
     C                   FOR       I = 2 TO 4
     C                   EVAL      X_KCH = 'AAA'
     C                   EVAL      X_KPK = I * 0.75
     C     XKEY          CHAIN     NATF8R
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %TRIMR(X_FIX)
     C                             + '/' + %CHAR(X_ZON)
     C                   ENDFOR
     C                   DSPLY                   MSG
     C                   SETON                                        LR
