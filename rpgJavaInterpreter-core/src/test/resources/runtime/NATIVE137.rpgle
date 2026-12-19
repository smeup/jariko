      * NATIVE137: EVAL into an element of an array of varying strings
      * past its end, in a procedure. Run by NativeRuntimeTest.
      * varyingArrayElementOutOfRangeInProcedure, which expects the same
      * error on both runtimes.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 = 5 characters, 10I 0 = integer; DIM(3) = array of 3
      * elements; VARYING = string of varying length); C = code; P ... B
      * and P ... E = start and end of a procedure, whose D lines are its
      * own (local) data; PR = its prototype, PI = its interface. CALLP =
      * call of a procedure; DO n I ... ENDDO = loop with I from 1 to n;
      * EVAL = assignment; SETON LR = end of program. The loop of FILL
      * assigns VAR(1) to VAR(4): VAR(4) does not exist, and the program
      * fails there.
     DVAR              S              5    DIM(3) VARYING
     DFILL             PR
     C                   CALLP     FILL()
     C                   SETON                                        LR
     PFILL             B
     DFILL             PI
     DJ                S             10I 0
     C                   DO        4             J
     C                   EVAL      VAR(J) = 'X'
     C                   ENDDO
     PFILL             E
