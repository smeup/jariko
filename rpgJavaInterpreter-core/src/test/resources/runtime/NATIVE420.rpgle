      * NATIVE420: RETURN of array elements of the program in
      * procedures that the old runtime runs. Run by NativeRuntimeTest
      * .returnOfProgramElementsInProceduresTheOldRuntimeRuns, which
      * keeps the statements with KEPT (the calls) on the old runtime:
      * the procedures then run on the old runtime's procedure
      * interpreter, which hands their statements to the native
      * runtime (compiled alone, as a program, because they have a
      * loop). NUM, QD.COD and DAE are arrays of the program: natively
      * their elements are read in its symbol table, as the old runtime
      * reads them, and the value computed as it computes it. PX,
      * called from PC, does not change NUM; PW, called from PB,
      * changes NUM(3), which the RETURN reads before the call: that
      * RETURN stays on the old runtime, which reads NUM(3) first. The
      * test expects the same output on both runtimes, and only that
      * statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; S = standalone variable; DIM =
      * array; DS = data structure, its fields below it; QUALIFIED =
      * its fields are named DS.FIELD; INZ = initial value); C = code;
      * P ... B / P ... E = start and end of a procedure. EVAL =
      * assignment; DO = loop with an index; RETURN = the value of the
      * procedure; %CHAR = the number as a string; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DNUM              S              3  0 DIM(3)
     DQD               DS                  QUALIFIED
     D  COD                           5  2 DIM(2)
     DDA               DS
     D  DAE                           5  2 DIM(2)
     DKEPT1            S              7  0
     DKEPT2            S              7  2
     DKEPT3            S              7  2
     DKEPT4            S              7  0
     DKEPT5            S              7  0
     DR                S             80    VARYING
     DPN               PR             7  0
     DPQ               PR             7  2
     DPE               PR             7  2
     DPC               PR             7  0
     DPB               PR             7  0
     DPX               PR             3  0
     DPW               PR             3  0
      * Expected: 50 3.75 -1.25 31 130 100
     C                   EVAL      NUM(1) = 10
     C                   EVAL      NUM(2) = 20
     C                   EVAL      NUM(3) = 30
     C                   EVAL      QD.COD(2) = 1.25
     C                   EVAL      DAE(1) = -1.25
     C                   EVAL      KEPT1 = PN()
     C                   EVAL      KEPT2 = PQ()
     C                   EVAL      KEPT3 = PE()
     C                   EVAL      KEPT4 = PC()
     C                   EVAL      KEPT5 = PB()
     C                   EVAL      R = %CHAR(KEPT1) + ' ' + %CHAR(KEPT2)
     C                             + ' ' + %CHAR(KEPT3) + ' '
     C                             + %CHAR(KEPT4) + ' ' + %CHAR(KEPT5)
     C                             + ' ' + %CHAR(NUM(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * PN: NUM(2) * 2 + NUM(1) = 50
     PPN               B
     DPN               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      I = 2
     C                   RETURN    NUM(I) * 2 + NUM(1)
     PPN               E
      * PQ: QD.COD(2) * 3 = 3.75
     PPQ               B
     DPQ               PI             7  2
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    QD.COD(2) * 3
     PPQ               E
      * PE: DAE(1) as it is, -1.25
     PPE               B
     DPE               PI             7  2
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    DAE(1)
     PPE               E
      * PC: NUM(3) + PX() = 30 + 1 = 31
     PPC               B
     DPC               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    NUM(3) + PX()
     PPC               E
      * PB: NUM(3), read first (30), + PW(), which makes NUM(3) 100
      * and gives 100: 130
     PPB               B
     DPB               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    NUM(3) + PW()
     PPB               E
      * PX: 1
     PPX               B
     DPX               PI             3  0
     C                   RETURN    1
     PPX               E
      * PW: NUM(3) = 100, then 100
     PPW               B
     DPW               PI             3  0
     C                   EVAL      NUM(3) = 100
     C                   RETURN    NUM(3)
     PPW               E
