      * NATIVE390: an element of an array field of a data structure local
      * to a procedure written past the end of the array (LD.ZA(K) = 1,
      * K = 4, ZA of 3 elements): the old runtime fails. Run by
      * NativeRuntimeTest.localStructureArrayFieldErrors, which expects
      * the same error on both runtimes, the procedure native.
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
     C                   EVAL      LD.ZA(K) = 1
     C     K             DSPLY
     PP                E
