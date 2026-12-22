      * NATIVE334: calls of procedures in expressions, natively, where
      * the data of the program each procedure changes decides the
      * order the statement reads it in: the native runtime finds that
      * data once for each procedure, and must find it for the right
      * procedure at each call. Run by NativeRuntimeTest.
      * procedureDataFoundOnce, which expects the same output on both
      * runtimes (values in the comments).
      *
      * RPG notes: see NATIVE333 (PR/PI and P ... B/E = a procedure,
      * VALUE = parameter passed by value, RETURN = its value). The old
      * runtime computes G + PG(5) from left to right: it reads G
      * before the call that changes it. IFEQ/ENDIF = if equal; EVAL =
      * assignment; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DG                S              5  0 INZ(10)
     DH                S              5  0 INZ(100)
     DX                S              5  0
     DPH               PR             5  0
     DpN                              5  0 VALUE
     DPG               PR             5  0
     DpN                              5  0 VALUE
     DRS               PR             5  0
     DpN                              5  0 VALUE
      * PH changes H only: X = 101
     C                   EVAL      X = PH(1)
     C     X             DSPLY
      * G after a call that does not change it: X = 103 + 10 = 113
     C                   EVAL      X = PH(2) + G
     C     X             DSPLY
      * G read before PG changes it to 15: X = 10 + 5 = 15
     C                   EVAL      X = G + PG(5)
     C     X             DSPLY
      * Again, G is 15 then 16: X = 15 + 1 = 16
     C                   EVAL      X = G + PG(1)
     C     X             DSPLY
      * RS, recursive, adds 1 to H at each of its 3 calls but the last:
      * H read before them, X = 103 + 3 + 2 + 1 = 109
     C                   EVAL      X = H + RS(3)
     C     X             DSPLY
      * G = 16, H = 106
     C     G             DSPLY
     C     H             DSPLY
     C                   SETON                                        LR
      * PH(n): adds n to H and gives H
     PPH               B
     DPH               PI             5  0
     DpN                              5  0 VALUE
     C                   EVAL      H = H + pN
     C                   RETURN    H
     PPH               E
      * PG(n): adds n to G and gives n
     PPG               B
     DPG               PI             5  0
     DpN                              5  0 VALUE
     C                   EVAL      G = G + pN
     C                   RETURN    pN
     PPG               E
      * RS(n): 0 for n = 0, else adds 1 to H and gives n + RS(n - 1)
     PRS               B
     DRS               PI             5  0
     DpN                              5  0 VALUE
     C     pN            IFEQ      0
     C                   RETURN    0
     C                   ENDIF
     C                   EVAL      H = H + 1
     C                   RETURN    pN + RS(pN - 1)
     PRS               E
