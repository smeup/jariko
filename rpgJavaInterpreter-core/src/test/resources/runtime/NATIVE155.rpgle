      * NATIVE155: a procedure that declares its own data structure L1
      * (LIKEDS of the program's Q1), which hides the program's L1:
      * L1.N1 in the procedure is its own field, not the program's. Run
      * by NativeRuntimeTest.qualifiedFieldHiddenInProcedure, which
      * expects the same output on both runtimes.
      *
      * RPG notes: see NATIVE120 (QUALIFIED = fields named DS.FIELD;
      * LIKEDS(Q1) = a structure with the fields of Q1 and its own
      * storage; 5 0 = zoned number of 5 digits) and NATIVE151 (PR/PI
      * and P ... B/E = a procedure, its D lines are its local data,
      * RETURN = its value; %CHAR = number as text; DSPLY = displayed
      * output; SETON LR = end of program).
     DQ1               DS                  QUALIFIED
     D N1                             5  0
     DL1               DS                  LIKEDS(Q1)
     DR                S             80    VARYING
     DSET              PR            80    VARYING
      * Expected: 99 from SET, then 7 (the program's L1.N1, unchanged)
     C                   EVAL      L1.N1 = 7
     C                   EVAL      R = SET()
     C     R             DSPLY
     C                   EVAL      R = %CHAR(L1.N1)
     C     R             DSPLY
     C                   SETON                                        LR
      * SET(): its own L1.N1 set to 99 and returned as text
     PSET              B
     DSET              PI            80    VARYING
     DL1               DS                  LIKEDS(Q1)
     C                   EVAL      L1.N1 = 99
     C                   RETURN    %CHAR(L1.N1)
     PSET              E
