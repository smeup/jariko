      * NATIVE307: the order of a procedure call and of the read of a
      * data structure that shares its storage with another one.
      * After EVAL DA = DB the old runtime makes DA hold the storage
      * of DB itself (issue #978): a procedure that writes a field of
      * DB changes the fields of DA too. A statement that reads DA
      * (a numeric field, a string field, the whole structure) and
      * calls such a procedure on its right must read DA before the
      * call, as the old runtime does. Also the other direction (a
      * procedure writing DA, a statement reading DB), the sharing
      * made by a procedure (SHR) and the read made in a procedure
      * (RDA). Run by NativeRuntimeTest.sharedStructuresAndCalls,
      * which expects the same output on both runtimes and checks
      * which statements of the main program run on the old runtime:
      * those that read a shared structure before such a call, not
      * the one on the unrelated structure DC.
      *
      * RPG notes: fixed format, D = declarations (DS = data
      * structure, the lines under it its fields, which share its
      * storage; S = standalone variable; 4 0 = zoned number of 4
      * digits; PR = prototype of a procedure, its return type and
      * its parameters, VALUE = passed by value). C = code: EVAL
      * assigns, DSPLY shows the value the test checks, %CHAR = a
      * number as text, %TRIMR = without trailing blanks, CALLP =
      * call. P ... B / P ... E = start and end of a procedure (PI =
      * its interface), RETURN = its value. SETON LR = end of
      * program.
     DDA               DS
     D  AN                            4  0
     D  AS                            4
     DDB               DS
     D  BN                            4  0
     D  BS                            4
     DDC               DS
     D  CN                            4  0
     DDX               DS
     D  XN                            4  0
     DDY               DS
     D  YN                            4  0
     DN                S              5  0
     DR                S             60    VARYING
     DPB               PR             4  0
     D  V                             4  0 VALUE
     DPS               PR             4
     D  V                             4    VALUE
     DPA               PR             4  0
     D  V                             4  0 VALUE
     DPY               PR             4  0
     D  V                             4  0 VALUE
     DSHR              PR
     DRDA              PR             5  0
      * DA = DB: DA then holds the storage of DB (AN 20, AS bbb).
     C                   EVAL      AN = 10
     C                   EVAL      AS = 'aaa'
     C                   EVAL      BN = 20
     C                   EVAL      BS = 'bbb'
     C                   EVAL      CN = 30
     C                   EVAL      DA = DB
      * A numeric field of DA read before PB writes BN: 20 + 1.
      * A string field of DA read before PS writes BS: bbb p.
      * DA whole read before PS writes BS: 0050p, then q.
      * Expected: 21 bbb p 0050pq
     C                   EVAL      N = AN + PB(50)
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      R = R + ' ' + %TRIMR(AS + PS('p'))
     C                   EVAL      R = R + ' ' + %TRIMR(DA) + PS('q')
     C     R             DSPLY
      * The other direction: BN read before PA writes AN: 50 + 1.
      * An unrelated structure DC: CN read, PB writes BN: 30 + 1.
      * Expected: 51 31 60
     C                   EVAL      N = BN + PA(60)
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      N = CN + PB(70)
     C                   EVAL      R = R + ' ' + %CHAR(N) + ' '
     C                             + %CHAR(AN - 10)
     C     R             DSPLY
      * SHR makes DX share the storage of DY: XN read before PY
      * writes YN: 40 + 1.
      * Expected: 41 80
     C                   EVAL      YN = 40
     C                   CALLP     SHR()
     C                   EVAL      N = XN + PY(80)
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(XN)
     C     R             DSPLY
      * RDA reads AN (now 70) before PB writes BN: 70 + 1.
      * Expected: 71 90
     C                   EVAL      N = RDA()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(AN)
     C     R             DSPLY
     C                   SETON                                        LR
      * PB: writes BN (of DB), returns 1
     PPB               B
     DPB               PI             4  0
     D  V                             4  0 VALUE
     C                   EVAL      BN = V
     C                   RETURN    1
     PPB               E
      * PS: writes BS (of DB), returns V
     PPS               B
     DPS               PI             4
     D  V                             4    VALUE
     C                   EVAL      BS = V
     C                   RETURN    V
     PPS               E
      * PA: writes AN (of DA), returns 1
     PPA               B
     DPA               PI             4  0
     D  V                             4  0 VALUE
     C                   EVAL      AN = V
     C                   RETURN    1
     PPA               E
      * PY: writes YN (of DY), returns 1
     PPY               B
     DPY               PI             4  0
     D  V                             4  0 VALUE
     C                   EVAL      YN = V
     C                   RETURN    1
     PPY               E
      * SHR: DX = DY, DX then holds the storage of DY
     PSHR              B
     DSHR              PI
     C                   EVAL      DX = DY
     PSHR              E
      * RDA: AN read before PB writes BN (of DB, shared with DA)
     PRDA              B
     DRDA              PI             5  0
     C                   RETURN    AN + PB(90)
     PRDA              E
