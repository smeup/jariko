      * Checks CHAIN, SETLL, SETGT, READ, READE and READP run natively
      * inside procedures (by the file layer of the old runtime, on the
      * interpreter of the program) give what the old runtime gives:
      * the record fields of the program filled, %FOUND, %EOF and
      * %EQUAL read in the procedure, a KLIST declared in the procedure,
      * a key in a variable of the program, and locals of the procedure
      * whose names the file statements do not reach. Run by
      * NativeFileDBTest.fileStatementsInProcedures on table NATF457
      * (records ABA 1 ABA1, ABC 1 ABC1, ABC 12 ABC12, XYZ 1 XYZ1, keyed
      * by KY1TST, KY2TST), which also expects that only the call of
      * case 6 is left to the old runtime in the main program: the
      * calls of the procedures are native only when the procedures
      * are.
      * RPG notes: see NATIVE457 (F = file declaration, KLIST/KFLD = a
      * key made of the fields named, factor 1 of a file operation = its
      * key, columns 71-76 = the indicators the operation sets, DSPLY =
      * the output the test asserts on, SETON LR = end of program).
      * Also: PR = prototype of a procedure, P ... B / P ... E = start
      * and end of a procedure, PI = its interface, S in a procedure =
      * a local variable, CALLP = call of a procedure, RETURN = the
      * value of the procedure, DOW = loop while the condition holds.
     FNATF457   IF   E           K DISK
     D K1              S              5
     D MSG             S             60
     D N               S              3  0
     D PCHN            PR             1
     D PCNT            PR             3  0
     D PLAST           PR             1
     D PPREV           PR             1
      * A KLIST of the main program, used by PPREV
     C     PKEY          KLIST
     C                   KFLD                    K1
      * 1. PCHN: CHAIN on the key ABC 12 of a KLIST of the procedure.
      * Expected: "1 0 ABC12 ABC12" (its result: %FOUND, then *IN50 off,
      * the key fields and DESTST)
     C                   EVAL      MSG = PCHN('ABC')
     C                   EXSR      SHOW
      * 2. PCHN on ABD 12: not found, the fields keep their values (the
      * key fields are those the procedure set). Expected:
      * "0 1 ABD12 KEPT"
     C                   EVAL      DESTST = 'KEPT'
     C                   EVAL      MSG = PCHN('ABD')
     C                   EXSR      SHOW
      * 3. PCNT: SETLL on the key K1 (ABC), then READE until %EOF: two
      * records, the fields of the last kept. Expected: "2 ABC12 ABC12"
     C                   EVAL      K1 = 'ABC'
     C                   EVAL      N = PCNT()
     C                   EVAL      MSG = %CHAR(N) + ' ' + KY1TST
     C                   EVAL      MSG = %TRIM(MSG) + %CHAR(KY2TST)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
      * 4. PLAST: SETLL on XYZ, READ twice: XYZ1, then the end of the
      * file (%EOF on). Expected: "1 0 XYZ1" then "1 1 XYZ1"
     C                   EVAL      K1 = 'XYZ'
     C                   EVAL      MSG = PLAST()
     C                   EVAL      MSG = %TRIM(MSG) + ' 1 ' + DESTST
     C                   DSPLY                   MSG
      * 5. PPREV: SETGT on ABC (K1, by a KLIST of the main program),
      * READP: ABC12, %EQUAL of the SETGT
      * and %EOF of the READP. Expected: "10 0 ABC12" (the old runtime
      * gives %EQUAL on after this SETGT)
     C                   EVAL      K1 = 'ABC'
     C                   EVAL      MSG = PPREV()
     C                   EVAL      MSG = %TRIM(MSG) + ' 0 ' + DESTST
     C                   DSPLY                   MSG
      * 6. *IN50 read before PCHN, whose CHAIN on XYZ 12 is not found
      * and sets *IN50 on: the old runtime reads *IN50 first (off), the
      * native runtime would run the call first, so this statement
      * stays on the old runtime (an indicator or a file status read
      * before a call keeps the statement there). Expected: "0 0 1" (*IN50 before the
      * call, the result of PCHN, *IN50 after it)
     C                   SETOFF                                       50
     C                   EVAL      MSG = %CHAR(*IN50) + ' ' + PCHN('XYZ')
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(*IN50)
     C                   DSPLY                   MSG
     C                   SETON                                        LR
      * SHOW: the result of PCHN, *IN50, the key fields, DESTST
     C     SHOW          BEGSR
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(*IN50)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + KY1TST
     C                   EVAL      MSG = %TRIM(MSG) + %CHAR(KY2TST)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   ENDSR
      * PCHN: CHAIN with the KLIST KEY of the procedure (the record
      * fields KY1TST and KY2TST, set from the parameter and 12);
      * returns %FOUND. Indicator 50 is on when not found.
     PPCHN             B
     D PCHN            PI             1
     D pK                             5    VALUE
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C                   EVAL      KY1TST = pK
     C                   EVAL      KY2TST = 12
     C     KEY           CHAIN     NATF457                            50
     C                   RETURN    %CHAR(%FOUND)
     PPCHN             E
      * PCNT: SETLL on K1, a variable of the program, then READE on
      * the same key until %EOF; returns how many records it read (in
      * C, a local of the procedure)
     PPCNT             B
     D PCNT            PI             3  0
     D C               S              3  0
     C     K1            SETLL     NATF457
     C     K1            READE     NATF457
     C                   DOW       NOT %EOF
     C                   EVAL      C = C + 1
     C     K1            READE     NATF457
     C                   ENDDO
     C                   RETURN    C
     PPCNT             E
      * PLAST: SETLL on K1, two READ: shows the first record and %EOF
      * after it, returns %EOF after the second
     PPLAST            B
     D PLAST           PI             1
     C     K1            SETLL     NATF457
     C                   READ      NATF457
     C                   EVAL      MSG = %CHAR(%FOUND) + ' '
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %CHAR(%EOF)
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   READ      NATF457
     C                   RETURN    %CHAR(%EOF)
     PPLAST            E
      * PPREV: SETGT on the KLIST PKEY of the main program (K1), READP;
      * returns %EQUAL of the SETGT and %EOF of the READP
     PPPREV            B
     D PPREV           PI             1
     D E               S              1
     C     PKEY          SETGT     NATF457
     C                   EVAL      E = %CHAR(%EQUAL)
     C                   READP     NATF457
     C                   RETURN    E + %CHAR(%EOF)
     PPPREV            E
