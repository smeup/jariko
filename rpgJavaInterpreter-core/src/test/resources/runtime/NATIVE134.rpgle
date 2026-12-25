      * NATIVE134: %LOOKUPGT in a procedure, of an array of the program
      * declared without ASCEND or DESCEND: the same error as the old
      * runtime gives. Run by NativeRuntimeTest.lookupGtInProcedure. RPG
      * notes: fixed format; D = declarations (A: array of 3 numbers; K:
      * integer; PR = prototype of a procedure, PI = its interface, VALUE
      * = parameter passed by value); C = code; P ... B and P ... E =
      * start and end of a procedure. %LOOKUPGT(value:array) = index of
      * the element closest to but greater than the value; EVAL =
      * assignment; RETURN = the value of the procedure; SETON LR = end of
      * program.
     DA                S              3  0 DIM(3)
     DK                S             10I 0
     DNEXT             PR            10I 0
     DpV                             10I 0 VALUE
     C                   EVAL      K = NEXT(1)
     C                   SETON                                        LR
      * NEXT(v): %LOOKUPGT of v in A, which fails (A has no ASCEND).
     PNEXT             B
     DNEXT             PI            10I 0
     DpV                             10I 0 VALUE
     C                   RETURN    %LOOKUPGT(pV:A)
     PNEXT             E
