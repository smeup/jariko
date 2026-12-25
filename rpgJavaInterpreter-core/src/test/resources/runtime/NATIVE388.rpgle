      * NATIVE388: array fields of data structures local to a procedure
      * (DS.FIELD(I)), read and written natively, and varying array
      * fields of data structures of the program. Run by
      * NativeRuntimeTest.localStructureArrayFields, which expects the
      * same output on both runtimes (the old runtime's) and no
      * statement handed to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, its fields on the lines below; 5S 2 = a zoned
      * number of 5 digits, 2 of them decimals; 5P 0 = packed; 7B 2 =
      * binary; 10I 0 = a 4-byte integer; a length alone = a string;
      * VARYING = of variable length; DIM(n) = an array of n elements;
      * INZ = initial value, INZ alone the default of the type; QUALIFIED
      * = fields named DS.FIELD; LIKEDS(X) = the fields of X); C = code.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface; VALUE = a parameter by value).
      * EVAL = assignment (+= adds to the target); DO n K ... ENDDO = loop
      * with K from 1 to n; RESET = back to the initial value; RETURN =
      * the value of the procedure; %CHAR = number as text; %LEN =
      * length; 'A' + B = text A followed by B; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DGD               DS                  QUALIFIED
     D  GZ                            3S 0 DIM(2) INZ(4)
     D  GV                            4    VARYING DIM(2) INZ('gv')
     DDV               DS
     D  VY                            4    VARYING DIM(2) INZ('ab')
     DR                S            120    VARYING
     DLDA              PR           120    VARYING
     DpK                              5  0 VALUE
      * LDA twice: its structures start from their initial values at each
      * call, whatever the previous call wrote (see LDA below).
      * Expected, with pK = 1 and then 2 (one line each; CA(K) keeps its
      * 3 characters, 'c1 '):
      * 0 .00 0 4gv|2.75 101 1.50 c1  v12 2L1;4.25 201 2.50 c2  abcd4
      * 3L2;97 3|0.
      * (2.75/4.25 become 3.75/5.25, 101/201 become 102/202 and 2L1/3L2
      * become 3L1/4L2 with pK = 2)
     C                   EVAL      R = LDA(1)
     C     R             DSPLY
     C                   EVAL      R = LDA(2)
     C     R             DSPLY
      * VY, a varying array field of DV (a structure of the program, not
      * QUALIFIED): 'ab' in each element, a longer value cut to its 4
      * characters, an empty one, and GD.GV(1) of the QUALIFIED GD.
      * Expected: 4 xyz1 0 [] 1 q
     C                   EVAL      VY(2) = 'xyz12'
     C                   EVAL      VY(1) = ''
     C                   EVAL      GD.GV(1) = 'q'
     C                   EVAL      R = %CHAR(%LEN(VY(2))) + ' ' + VY(2) + ' '
     C                   EVAL      R = R + %CHAR(%LEN(VY(1))) + ' [' + VY(1)
     C                   EVAL      R = R + '] ' + %CHAR(%LEN(GD.GV(1)))
     C                   EVAL      R = R + ' ' + GD.GV(1)
     C     R             DSPLY
     C                   SETON                                        LR
      * LDA: LD has INZ, so its numeric elements start at zero and its
      * varying ones empty; NX, right after the array ZA, keeps 9. LL is
      * LIKEDS(GD) assigned GD (a copy: 4 and 'gv' in its elements). It
      * shows them, then in a loop writes each kind of element (zoned ZA,
      * also by +=, packed PA, binary BA, fixed string CA, varying VA
      * from its own value, the fields of LL), a value longer than VA(2)
      * (cut to 4) and IA(2) = 7, stored as an integer and read back as 7
      * (issue #1008 fixed: before, its digits were stored as text and
      * read back as 538976311). It shows them all, then RESET LD and
      * shows ZA(2) and VA(1) again (zero and empty).
     PLDA              B
     DLDA              PI           120    VARYING
     DpK                              5  0 VALUE
     DLD               DS                  QUALIFIED INZ
     D  ZA                            5S 2 DIM(3)
     D  NX                            3S 0 INZ(9)
     D  PA                            5P 0 DIM(2)
     D  BA                            7B 2 DIM(2)
     D  IA                           10I 0 DIM(2)
     D  CA                            3    DIM(2)
     D  VA                            4    VARYING DIM(2)
     DLL               DS                  LIKEDS(GD)
     DK                S              5  0
     DOUT              S            120    VARYING
     C                   EVAL      LL = GD
     C                   EVAL      OUT = %CHAR(LD.ZA(1)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LD.BA(2)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(%LEN(LD.VA(1))) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LL.GZ(2)) + LL.GV(1) + '|'
     C                   DO        2             K
     C                   EVAL      LD.ZA(K) = K * 1.5 + pK
     C                   EVAL      LD.ZA(K) += 0.25
     C                   EVAL      LD.PA(K) = K * 100 + pK
     C                   EVAL      LD.BA(K) = K + 0.5
     C                   EVAL      LD.CA(K) = 'c' + %CHAR(K)
     C                   EVAL      LD.VA(K) = LD.VA(K) + 'v' + %CHAR(K)
     C                   EVAL      LL.GZ(K) = K + pK
     C                   EVAL      LL.GV(K) = 'L' + %CHAR(K)
     C                   ENDDO
     C                   EVAL      LD.VA(2) = 'abcdefg'
     C                   EVAL      LD.IA(2) = 7
     C                   DO        2             K
     C                   EVAL      OUT = OUT + %CHAR(LD.ZA(K)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LD.PA(K)) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LD.BA(K)) + ' '
     C                   EVAL      OUT = OUT + LD.CA(K) + ' ' + LD.VA(K)
     C                   EVAL      OUT = OUT + %CHAR(%LEN(LD.VA(K))) + ' '
     C                   EVAL      OUT = OUT + %CHAR(LL.GZ(K)) + LL.GV(K) + ';'
     C                   ENDDO
     C                   EVAL      OUT = OUT + %CHAR(LD.NX) + %CHAR(LD.IA(2))
     C                   EVAL      OUT = OUT + ' ' + %CHAR(%LEN(LD.CA(1)))
     C                   RESET                   LD
     C                   EVAL      OUT = OUT + '|' + %CHAR(LD.ZA(2))
     C                   EVAL      OUT = OUT + LD.VA(1) + '.'
     C                   RETURN    OUT
     PLDA              E
