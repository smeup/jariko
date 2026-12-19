      * Checks file statements inside loops on the native runtime: they
      * run on the old runtime and synchronize only the record fields,
      * the KLIST fields and the variables they name, while the loop
      * counters stay native.
      * Run by Chain2KeysDBTest.fileStatementsInLoops (records ABA 1,
      * ABC 1, ABC 12, XYZ 1 of MYFILE2).
      * RPG notes: fixed format, F = file declaration (keyed, input),
      * D = declarations, C = code, KLIST/KFLD = a composite key built
      * from the named fields, DSPLY = the output the test asserts on,
      * SETON LR = end of program.
     FMyFile2   if   e           k disk
     D i               S              2  0
     D n               S              3  0
     D sum             S              5  0
     D k1              S              5
     D msg             S             52
      * Full key (record fields) and partial key (a standalone variable)
     C     Key           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C     PKey          KLIST
     C                   KFLD                    k1
      * CHAIN in a loop, its key fields set natively before each one.
      * Expected: "Chain 1: ABC1", "Chain 2: ABC12", "Chain 3: not found"
     C                   for       i = 1 to 3
     C                   eval      KY1TST = 'ABC'
     C                   if        i = 1
     C                   eval      KY2TST = 1
     C                   else
     C                   eval      KY2TST = i * 6
     C                   endif
     C     Key           chain     MyFile2
     C                   if        %found
     C                   eval      msg = 'Chain ' + %char(i) + ': ' + DESTST
     C                   else
     C                   eval      msg = 'Chain ' + %char(i) + ': not found'
     C                   endif
     C                   dsply                   msg
     C                   endfor
      * READE on the partial key ABC: count and sum of KY2TST.
      * Expected: "Reade: 2 13"
     C                   eval      k1 = 'ABC'
     C     PKey          setll     MyFile2
     C     PKey          reade     MyFile2
     C                   dow       not %eof
     C                   eval      n = n + 1
     C                   eval      sum = sum + KY2TST
     C     PKey          reade     MyFile2
     C                   enddo
     C                   eval      msg = 'Reade: ' + %char(n) + ' ' + %char(sum)
     C                   dsply                   msg
      * READ of the whole file, the first letter of each key appended.
      * Expected: "Read: 4 AAAX"
     C                   eval      n = 0
     C                   clear                   msg
     C     *loval        setll     MyFile2
     C                   read      MyFile2
     C                   dow       not %eof
     C                   eval      n = n + 1
     C                   eval      msg = %trim(msg) + %subst(KY1TST:1:1)
     C                   read      MyFile2
     C                   enddo
     C                   eval      msg = 'Read: ' + %char(n) + ' ' + msg
     C                   dsply                   msg
     C                   seton                                        lr
