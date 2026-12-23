      * Checks file statements in loops whose key and record fields are
      * held natively: the key is built from the native variables and
      * the record read goes straight into them (no copy through the
      * old runtime at each record), for strings (fixed and varying)
      * and numbers (zoned, packed, binary, integer, unsigned, with
      * decimals and negative values). Run by
      * NativeFileDBTest.numbersAndStringsInLoops on table NATF468,
      * created again before each run, with the records (KCH, KPK, FIX,
      * VAR, ZON, PKD, BIN, INT, UNS), keyed by KCH, KPK:
      *   AAA 1.50 'FIX1' 'V1'   12.34  -1.234  12        -7     3
      *   AAA 2.25 'F2 X' 'V2  ' -0.05  100.5   -3 2147483647 65535
      *   BBB 0    ''     ''      0      0       0         0     0
      * (VAR is VARCHAR: 'V2  ' keeps its two trailing blanks).
      * BIN, INT and UNS (types B, I and U) get the text the database
      * gives decoded as their storage bytes by the old runtime ("12"
      * becomes x'00003132' = 12849): not what IBM i gives, copied by
      * the native runtime (the expected values below are those).
      * RPG notes: see NATIVE457 (F = file declaration, E = its fields
      * come from the database and become variables of the program,
      * U = update, A = add records, K = keyed; KLIST/KFLD = a key made
      * of the fields named; factor 1 of a file operation = its key;
      * NATF4R = the record format, the name WRITE and UPDATE take;
      * DSPLY = the output the test asserts on, SETON LR = end).
     FNATF468   UF A E           K DISK
     D N               S              3  0
     D I               S              3  0
     D SZ              S              9  2
     D SP              S             11  3
     D SI              S             11  0
     D K               S              3
     D CAT             S             60    VARYING
     D MSG             S             80
     C     KEY           KLIST
     C                   KFLD                    KCH
     C                   KFLD                    KPK
      * 1. READ of the whole file in a loop: the numbers summed, the
      * strings joined, the varying one with its length.
      * Expected: "1 3 12.29 99.266 7695873976" (the last: B, I, U) then
      * "FIX1/V1:2|F2 X/V2  :4|/:0|"
     C     *LOVAL        SETLL     NATF468
     C                   READ      NATF468
     C                   DOW       NOT %EOF
     C                   EVAL      N = N + 1
     C                   EVAL      SZ = SZ + ZON
     C                   EVAL      SP = SP + PKD
     C                   EVAL      SI = SI + BIN + INT + UNS
     C                   EVAL      CAT = CAT + %TRIMR(FIX) + '/' + VAR
     C                             + ':' + %CHAR(%LEN(VAR)) + '|'
     C                   READ      NATF468
     C                   ENDDO
     C                   EVAL      MSG = '1 ' + %CHAR(N) + ' ' + %CHAR(SZ)
     C                             + ' ' + %CHAR(SP) + ' ' + %CHAR(SI)
     C                   DSPLY                   MSG
     C                   DSPLY                   CAT
      * 2. CHAIN in a FOR loop with the KLIST (KCH, KPK) set natively:
      * KPK = 0.75 (not found: the fields keep the last record read),
      * 1.50 and 2.25 (found). Expected: "2 0//.00 1/FIX1/12.34
      * 1/F2 X/-.05"
     C                   EVAL      MSG = '2'
     C                   FOR       I = 1 TO 3
     C                   EVAL      KCH = 'AAA'
     C                   EVAL      KPK = I * 0.75
     C     KEY           CHAIN     NATF468
     C                   IF        %FOUND
     C                   EVAL      MSG = %TRIM(MSG) + ' 1/'
     C                   ELSE
     C                   EVAL      MSG = %TRIM(MSG) + ' 0/'
     C                   ENDIF
     C                   EVAL      MSG = %TRIM(MSG) + %TRIMR(FIX) + '/'
     C                             + %CHAR(ZON)
     C                   ENDFOR
     C                   DSPLY                   MSG
      * 3. SETLL with a variable as the key, then READ in a loop until
      * the key changes. Expected: "3 BBB 808464432 1" (INT 0)
     C                   EVAL      K = 'BBB'
     C                   EVAL      N = 0
     C     K             SETLL     NATF468
     C                   READ      NATF468
     C                   DOW       NOT %EOF AND KCH = K
     C                   EVAL      N = N + 1
     C                   EVAL      MSG = '3 ' + KCH + ' ' + %CHAR(INT)
     C                   READ      NATF468
     C                   ENDDO
     C                   EVAL      MSG = %TRIMR(MSG) + ' ' + %CHAR(N)
     C                   DSPLY                   MSG
      * 4. WRITE in a loop of two records CCC 1 and CCC 2, each field
      * set natively, then CHAIN of each in a loop: the values written
      * read back. Expected: "4 W1/V1 :3/1.50/-1.000/825241648
      * W2/V2 :3/3.00/-2.000/842018864" (BIN 1 and 2)
     C                   FOR       I = 1 TO 2
     C                   EVAL      KCH = 'CCC'
     C                   EVAL      KPK = I
     C                   EVAL      FIX = 'W' + %CHAR(I)
     C                   EVAL      VAR = 'V' + %CHAR(I) + ' '
     C                   EVAL      ZON = I * 1.5
     C                   EVAL      PKD = -I
     C                   EVAL      BIN = I
     C                   EVAL      INT = -I * 1000
     C                   EVAL      UNS = I * 10
     C                   WRITE     NATF4R
     C                   ENDFOR
     C                   EVAL      MSG = '4'
     C                   FOR       I = 1 TO 2
     C                   EVAL      KCH = 'CCC'
     C                   EVAL      KPK = I
     C                   EVAL      FIX = *BLANKS
     C                   EVAL      ZON = 0
     C     KEY           CHAIN     NATF468
     C                   EVAL      MSG = %TRIM(MSG) + ' ' + %TRIMR(FIX)
     C                             + '/' + VAR + ':' + %CHAR(%LEN(VAR))
     C                             + '/' + %CHAR(ZON) + '/' + %CHAR(PKD)
     C                             + '/' + %CHAR(BIN)
     C                   ENDFOR
     C                   DSPLY                   MSG
      * 5. UPDATE after a CHAIN in a FOR loop: ZON of the records AAA
      * 1.50 and AAA 2.25 plus 1, then the sum read again.
      * Expected: "5 14.29"
     C                   FOR       I = 2 TO 3
     C                   EVAL      KCH = 'AAA'
     C                   EVAL      KPK = I * 0.75
     C     KEY           CHAIN     NATF468
     C                   EVAL      ZON = ZON + 1
     C                   UPDATE    NATF4R
     C                   ENDFOR
     C                   EVAL      K = 'AAA'
     C                   EVAL      SZ = 0
     C     K             SETLL     NATF468
     C     K             READE     NATF468
     C                   DOW       NOT %EOF
     C                   EVAL      SZ = SZ + ZON
     C     K             READE     NATF468
     C                   ENDDO
     C                   EVAL      MSG = '5 ' + %CHAR(SZ)
     C                   DSPLY                   MSG
     C                   SETON                                        LR
