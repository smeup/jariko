      * NATIVE312: CLEAR of whole data structures, which the native
      * runtime makes by copying the image of the cleared storage,
      * computed once: blanks, then the fields in their order (zero for
      * a number, length 0 for a VARYING string, blanks again for a
      * string after the first number), so that of fields over each other
      * the one cleared last wins; new storage at every CLEAR (a copy
      * EVAL Q2 = Q made, which shared the storage, keeps its values);
      * of a structure with OCCURS the current occurrence only; in a
      * procedure, of a structure of the program and of a local one.
      * Run by NativeRuntimeTest.structureClear, which expects the same
      * output on both runtimes and that no statement of the main
      * program runs on the old runtime.
      *
      * RPG notes: see NATIVE309; CLEAR = blanks and zeros; OVERLAY(F:n)
      * = a field over F from its character n; 5P 2 = packed number of 5
      * digits and 2 decimals (3 bytes); 10I 0 = integer of 4 bytes;
      * 1N = indicator ('1' on, '0' off); VARYING = string with its
      * length stored in 2 bytes before it; *LOVAL = characters x'00';
      * OCCURS(3) = 3 copies of the structure, "n OCCUR OCC" picks copy
      * n, which its fields then read and write; RESET = back to the
      * initial value (INZ).
     DREC              DS
     D  RS1                           8
     D  RN                            4  0 OVERLAY(RS1:1)
     D  RS2                           4    OVERLAY(RS1:3)
     D  RP                            5P 2
     D  RV                           10    VARYING
     D  RI                           10I 0
     D  RF                            1N
     D  RC                            3
     DQ                DS                  QUALIFIED
     D  N                             5  0
     D  S                             4
     DQ2               DS                  LIKEDS(Q)
     DOCC              DS                  OCCURS(3)
     D  ON                            5  0
     D  OS                            4
     DCLP              PR             7  0
     DLCL              PR             7  0
     DBUF              S             60
     DN                S              7  0
     DR                S             80    VARYING
      * REC filled, then cleared: RS1 (characters 1-8) blank, RN over
      * its first 4 zeros, then RS2 over characters 3-6 blank again:
      * '00      '; RP .00, RV of length 0, RI 0, RC blank.
      * Expected: [00      ] .00 0 0 [   ]
     C                   EVAL      RS1 = 'ABCDEFGH'
     C                   EVAL      RP = 12.34
     C                   EVAL      RV = 'hello'
     C                   EVAL      RI = 77
     C                   EVAL      RF = *ON
     C                   EVAL      RC = 'xyz'
     C                   CLEAR                   REC
     C                   EVAL      R = '[' + RS1 + '] ' + %CHAR(RP) + ' '
     C                   EVAL      R = R + %CHAR(%LEN(RV)) + ' ' + %CHAR(RI)
     C                   EVAL      R = R + ' [' + RC + ']'
     C     R             DSPLY
      * The storage of REC as a string: the 2 bytes of the length of
      * RV (characters 12-13) are x'00' (length 0), RF (character 28)
      * is off, left blank by the old runtime (IBM i: '0').
      * Expected: len0 off [ ]
     C                   EVAL      BUF = REC
     C                   IF        %SUBST(BUF:12:2) = *LOVAL
     C                   EVAL      R = 'len0'
     C                   ELSE
     C                   EVAL      R = 'other'
     C                   ENDIF
     C                   IF        RF
     C                   EVAL      R = R + ' on'
     C                   ELSE
     C                   EVAL      R = R + ' off'
     C                   ENDIF
     C                   EVAL      R = R + ' [' + %SUBST(BUF:28:1) + ']'
     C     R             DSPLY
      * Q2 = Q shares the storage of Q; CLEAR Q gives Q new storage,
      * so Q2.N keeps 5 when Q.N becomes 7; CLEAR of Q2 (LIKEDS).
      * Expected: 7 5 [    ] 0 7
     C                   EVAL      Q.N = 5
     C                   EVAL      Q.S = 'ab'
     C                   EVAL      Q2 = Q
     C                   CLEAR                   Q
     C                   EVAL      Q.N = 7
     C                   EVAL      R = %CHAR(Q.N) + ' ' + %CHAR(Q2.N)
     C                   EVAL      R = R + ' [' + Q.S + ']'
     C                   CLEAR                   Q2
     C                   EVAL      R = R + ' ' + %CHAR(Q2.N) + ' ' + %CHAR(Q.N)
     C     R             DSPLY
      * OCC: occurrence 1 gets 11 'aa', occurrence 2 22 'bb'; CLEAR
      * with occurrence 2 current clears it only.
      * Expected: 0[    ] 11aa
     C     1             OCCUR     OCC
     C                   EVAL      ON = 11
     C                   EVAL      OS = 'aa'
     C     2             OCCUR     OCC
     C                   EVAL      ON = 22
     C                   EVAL      OS = 'bb'
     C                   CLEAR                   OCC
     C                   EVAL      R = %CHAR(ON) + '[' + OS + ']'
     C     1             OCCUR     OCC
     C                   EVAL      R = R + ' ' + %CHAR(ON) + OS
     C     R             DSPLY
      * CLP clears Q, a structure of the program, and gives Q.N + 1;
      * LCL clears and resets its local structure (see below).
      * Expected: 1 0 63
     C                   EVAL      Q.N = 9
     C                   EVAL      N = CLP()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(Q.N)
     C                   EVAL      N = LCL()
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * CLP: CLEAR of Q (of the program), returns Q.N + 1
     PCLP              B
     DCLP              PI             7  0
     C                   CLEAR                   Q
     C                   RETURN    Q.N + 1
     PCLP              E
      * LCL: LOC.V = 4, CLEAR LOC gives 0, + 3 = 3; LOC.V = 2, RESET
      * LOC gives its INZ 6: 3 + 6 * 10 = 63
     PLCL              B
     DLCL              PI             7  0
     DLOC              DS                  QUALIFIED
     D  V                             5  0 INZ(6)
     D  T                             3
     DW                S              7  0
     C                   EVAL      LOC.V = 4
     C                   CLEAR                   LOC
     C                   EVAL      W = LOC.V + 3
     C                   EVAL      LOC.V = 2
     C                   RESET                   LOC
     C                   RETURN    W + LOC.V * 10
     PLCL              E
