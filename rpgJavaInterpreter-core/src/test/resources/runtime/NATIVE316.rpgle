      * NATIVE316: a string element of an array field read with an index
      * out of the array. The native runtime reads string elements of
      * array fields from the storage of their structure; out of range it
      * must fail as the old runtime does. Run by
      * NativeRuntimeTest.structureStringElementOutOfRange, which expects
      * the same error on both runtimes.
      *
      * RPG notes: see NATIVE315 (fixed format, DS, DIM, OVERLAY, DSPLY).
      * ADES(J) with J = 4 is past the 3 elements: the program fails there.
     DART              DS
     D  REC                           8    DIM(3)
     D  ACOD                          3    OVERLAY(REC:1)
     D  ADES                          5    OVERLAY(REC:*NEXT)
     D  NUM                           5  0
     DJ                S              7  0
     DR                S             80    VARYING
     C                   EVAL      J = 4
     C                   EVAL      R = '[' + ADES(J) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
