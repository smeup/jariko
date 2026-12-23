      * Checks CLEAR of record formats run natively: the old runtime
      * assigns *BLANKS to each field of the format (blanks to a string,
      * zero to a number, off to an indicator, the lowest timestamp), to
      * the variable of the program with the name of the field (prefixed
      * or renamed). Run by NativeFileDBTest.clearOfRecordFormats on the
      * tables NATF457 (see NATIVE457), NATF468 (see NATIVE468) and
      * NATF469 (see NATIVE469), created again before each run.
      * RPG notes: see NATIVE457 and NATIVE469 (F = file declaration,
      * E = its fields become variables of the program, K = keyed;
      * RENAME(A:B) = the record format A is called B here, PREFIX(P_) =
      * each field is called P_ + its name; DS = a data structure, its
      * subfields given by their positions; KLIST/KFLD = a key made of
      * the fields named; CLEAR of a record format name = clear all its
      * fields; 99 or N99 before an operation = run it only when the
      * indicator 99 is on, or off; DSPLY = the output the test asserts
      * on, SETON LR = end of program).
     FNATF468   IF   E           K DISK
     FNATF469   IF   E           K DISK
     FNATF457   IF   E           K DISK    RENAME(NATF4R:NATF7R) PREFIX(P_)
     D DS1             DS
     D  D69                    1     10
     D  D69A                   1      3
     D I               S              3  0
     D MSG             S             80
     C     KEY           KLIST
     C                   KFLD                    KCH
     C                   KFLD                    KPK
      * 1. CHAIN of NATF468 (AAA 1.50: FIX1), then CLEAR of its format:
      * strings blank, numbers of every kind zero. The varying VAR gets 8
      * blanks (length 8): the old runtime coerces *BLANKS to its type, a
      * CLEAR of the variable alone gives it length 0.
      * Expected: "1 FIX1    /.00//8/.00/.000/0/0/0"
     C                   EVAL      KCH = 'AAA'
     C                   EVAL      KPK = 1.50
     C     KEY           CHAIN     NATF468
     C                   EVAL      MSG = '1 ' + %TRIM(FIX)
     C                   CLEAR                   NATF4R
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + KCH + '/'
     C                              + %CHAR(KPK) + '/' + %TRIM(FIX) + '/'
     C                              + %CHAR(%LEN(VAR)) + '/'
     C                              + %CHAR(ZON) + '/' + %CHAR(PKD) + '/'
     C                              + %CHAR(BIN)
     C                              + '/' + %CHAR(INT) + '/' + %CHAR(UNS)
     C                   DSPLY                   MSG
      * 2. READ of NATF469 (A01), then CLEAR of its format: the key,
      * the timestamp (the old runtime assigns it), the indicator, the
      * field over the data structure DS1 and the shared DESTST. Expected:
      * "2 A01DSASHR-A [   /          /]/0001-01-01-00.00.00.000000/0"
     C                   READ      NATF469
     C                   EVAL      MSG = '2 ' + K69 + D69A + DESTST
     C                   CLEAR                   NATF9R
     C                   EVAL      MSG = %TRIM(MSG) + ' [' + K69 + '/'
     C                              + DS1 + '/'
     C                              + %TRIM(DESTST) + ']/' + %CHAR(TSP)
     C                   IF        FLG
     C                   EVAL      MSG = %TRIM(MSG) + '/1'
     C                   ELSE
     C                   EVAL      MSG = %TRIM(MSG) + '/0'
     C                   ENDIF
     C                   DSPLY                   MSG
      * 3. READ of the prefixed, renamed NATF457 in a loop, each record
      * cleared after it is read: its description, then the cleared
      * key fields. Expected: "3 ABA1/0 ABC1/0 ABC12/0"
     C                   EVAL      MSG = '3'
     C                   FOR       I = 1 TO 3
     C                   READ      NATF7R
     C                   EVAL      MSG = %TRIM(MSG) + ' '
     C                              + %TRIM(P_DESTST) + '/'
     C                   CLEAR                   NATF7R
     C                   EVAL      MSG = %TRIM(MSG) + %TRIM(P_KY1TST)
     C                              + %CHAR(P_KY2TST)
     C                   ENDFOR
     C                   DSPLY                   MSG
      * 4. CLEAR conditioned by an indicator: after the CHAIN of AAA
      * 2.25 (F2 X), the CLEAR with 99 on does not run (99 is off), the
      * one with 99 off does. Expected: "4 F2 X/-.05 /.00"
     C                   EVAL      KCH = 'AAA'
     C                   EVAL      KPK = 2.25
     C     KEY           CHAIN     NATF468
     C   99              CLEAR                   NATF4R
     C                   EVAL      MSG = '4 ' + %TRIM(FIX) + '/' + %CHAR(ZON)
     C  N99              CLEAR                   NATF4R
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %TRIM(FIX) + '/'
     C                              + %CHAR(ZON)
     C                   DSPLY                   MSG
     C                   SETON                                        LR
