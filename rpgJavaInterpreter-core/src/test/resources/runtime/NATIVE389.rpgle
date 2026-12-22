      * NATIVE389: an element of an array field of a data structure local
      * to a procedure read past the end of the array (LD.ZA(K), K = 4,
      * ZA of 3 elements): the old runtime fails. Run by
      * NativeRuntimeTest.localStructureArrayFieldErrors, which expects
      * the same error on both runtimes, the procedure native. NX, right
      * after ZA, holds digits, so that a read past the array would find
      * a number there.
      * RPG notes: see NATIVE388.
     DP                PR
     C                   CALLP     P()
     C                   SETON                                        LR
      * P: the error comes before DSPLY
     PP                B
     DP                PI
     DLD               DS                  QUALIFIED INZ
     D  ZA                            5S 2 DIM(3)
     D  NX                            5S 2 INZ(9)
     DK                S              5  0 INZ(4)
     DX                S              5  2
     C                   EVAL      X = LD.ZA(K)
     C     X             DSPLY
     PP                E
