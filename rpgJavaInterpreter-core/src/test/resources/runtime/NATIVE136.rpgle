      * NATIVE136: EVAL into an element of an array of varying strings
      * past its end. Run by NativeRuntimeTest.varyingArrayElementOutOfRange,
      * which expects the same error on both runtimes.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 = 5 characters, 10I 0 = integer; DIM(3) = array of 3
      * elements; VARYING = string of varying length); C = code. DO n I
      * ... ENDDO = loop with I from 1 to n; EVAL = assignment; SETON LR =
      * end of program. The loop assigns VAR(1) to VAR(4): VAR(4) does not
      * exist, and the program fails there.
     DVAR              S              5    DIM(3) VARYING
     DI                S             10I 0
     C                   DO        4             I
     C                   EVAL      VAR(I) = 'X'
     C                   ENDDO
     C                   SETON                                        LR
