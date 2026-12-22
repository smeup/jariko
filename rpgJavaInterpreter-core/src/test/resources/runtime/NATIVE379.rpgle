      * NATIVE379: a varying array a procedure declares with INZ('xy'),
      * run by NativeRuntimeTest.varyingArrayWithInzError, which
      * expects the same error on both runtimes: the old runtime
      * gives the elements 'xy' as strings that are not varying, which
      * it refuses to assign to the array. The procedure stays on the
      * old runtime. RPG notes: see NATIVE377.
     DP                PR             4    VARYING
     DR                S              4    VARYING
     C                   EVAL      R = P()
     C     R             DSPLY
     C                   SETON                   LR
      * P: its first element
     PP                B
     DP                PI             4    VARYING
     DAV               S              4    VARYING DIM(2) INZ('xy')
     C                   RETURN    AV(1)
     PP                E
