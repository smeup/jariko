      * NATIVE417: EVAL into a variable of the program, and calls that
      * change it, in procedures that the old runtime runs. Run by
      * NativeRuntimeTest.evalOfProgramDataInProceduresTheOldRuntimeRu
      * ns, which keeps the statements with KEPT (the calls) on the old
      * runtime: the procedures then run on the old runtime's
      * procedure interpreter, which hands their statements to the
      * native runtime (compiled alone, as a program, because they
      * have a loop). G and S are variables of the program: natively
      * they are read and written in its symbol table, as the old
      * runtime reads and writes them. PG, called from them, changes G:
      * a statement that reads G before the call (PE, PK) stays on the
      * old runtime, which reads G first; one that reads it after the
      * call (PB, PF) is native. PW declares no data of its own. The
      * test expects the same output on both runtimes, and only those
      * statements left to the old one.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; VALUE = parameter passed by
      * value; S = standalone variable; VARYING = string of varying
      * length; INZ = initial value); C = code; P ... B / P ... E =
      * start and end of a procedure. EVAL = assignment (X += V is
      * X = X + V); DO = loop with an index; RETURN = the value of the
      * procedure; %CHAR = the number as a string; %TRIM = the string
      * without blanks around; DSPLY = the output the test asserts on;
      * DOW = loop while the condition holds; SETON LR = end of
      * program.
     DG                S              5  0 INZ(10)
     DS                S             10    INZ('hi')
     DKEPT1            S              7  0
     DKEPT2            S              7  0
     DKEPT3            S              7  0
     DKEPT4            S              7  0
     DKEPT5            S              7  0
     DKEPTS            S             20    VARYING
     DKEPT6            S              7  0
     DR                S             80    VARYING
     DPI               PR             7  0
     DpN                              5  0 VALUE
     DPB               PR             7  0
     DPE               PR             7  0
     DPF               PR             7  0
     DPK               PR             7  0
     DPW               PR             7  0
     DPG               PR             7  0
     DpN                              5  0 VALUE
     DPT               PR            20    VARYING
     DpS                             10    VALUE
      * Expected: 25 38 39 54 66 [abhi        ] 70 70
     C                   EVAL      KEPT1 = PI(3)
     C                   EVAL      KEPT2 = PB()
     C                   EVAL      KEPT3 = PE()
     C                   EVAL      KEPT4 = PF()
     C                   EVAL      KEPT5 = PK()
     C                   EVAL      KEPTS = PT('ab  ')
     C                   EVAL      G = G + 1
     C                   EVAL      KEPT6 = PW()
     C                   EVAL      R = %CHAR(KEPT1) + ' ' + %CHAR(KEPT2)
     C                             + ' ' + %CHAR(KEPT3) + ' '
     C                             + %CHAR(KEPT4) + ' ' + %CHAR(KEPT5)
     C                             + ' [' + KEPTS + '] ' + %CHAR(KEPT6)
     C                             + ' ' + %CHAR(G)
     C     R             DSPLY
     C                   SETON                                        LR
      * PI: G (10) + 1 = 11, += 3 = 14, * 2 - 3 = 25
     PPI               B
     DPI               PI             7  0
     DpN                              5  0 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G = G + 1
     C                   EVAL      G += pN
     C                   EVAL      G = G * 2 - pN
     C                   RETURN    G
     PPI               E
      * PB: PG(1) makes G 26 and gives 12, then G: 12 + 26 = 38
     PPB               B
     DPB               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    PG(1) + G
     PPB               E
      * PE: G (26) read before PG(2), which makes G 28 and gives 13:
      * G = 26 + 13 = 39 (left to the old runtime: G read first)
     PPE               B
     DPE               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G = G + PG(2)
     C                   RETURN    G
     PPE               E
      * PF: PG(2) makes G 41 and gives 13, then G: G = 13 + 41 = 54
     PPF               B
     DPF               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G = PG(2) + G
     C                   RETURN    G
     PPF               E
      * PK: G += PG(1) is G = G + PG(1): G (54) read first, PG makes G
      * 55 and gives 12: 54 + 12 = 66 (left to the old runtime)
     PPK               B
     DPK               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G += PG(1)
     C                   RETURN    G
     PPK               E
      * PW: no data of its own (no parameter, no variable): G (67) up
      * to 70 in a loop, then G
     PPW               B
     DPW               PI             7  0
     C                   DOW       G < 70
     C                   EVAL      G = G + 1
     C                   ENDDO
     C                   RETURN    G
     PPW               E
      * PG: G + pN, then pN + 11
     PPG               B
     DPG               PI             7  0
     DpN                              5  0 VALUE
     C                   EVAL      G = G + pN
     C                   RETURN    pN + 11
     PPG               E
      * PT: its parameter trimmed, then S ('hi' and 8 blanks):
      * 'abhi        '
     PPT               B
     DPT               PI            20    VARYING
     DpS                             10    VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    %TRIM(pS) + S
     PPT               E
