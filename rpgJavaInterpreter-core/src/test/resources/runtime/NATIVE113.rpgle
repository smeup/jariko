      * NATIVE113: %PARMS on the native runtime, the number of parameters
      * the caller passed. Run by NativeRuntimeTest.parms with 0, 1 and 2
      * parameters, which expects on both runtimes: 0 NONE, then 10 ONE,
      * then 20 TWO; it also checks that the program runs natively.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 2 0 = number of 2 digits, 10 = string of 10 characters); C = code.
      * *ENTRY PLIST with its PARM lines = the parameters of the program,
      * none of them mandatory (they are not read here). EVAL = assignment;
      * IF/ELSEIF/ELSE/ENDIF = conditions; %CHAR = number as text; %TRIM =
      * without blanks around; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DP1               S              2  0
     DP2               S              2  0
     DN                S              3  0
     DW                S             10
     DR                S             20    VARYING
     C     *ENTRY        PLIST
     C                   PARM                    P1
     C                   PARM                    P2
      * N is ten times the number of parameters; W names it.
     C                   EVAL      N = %PARMS * 10
     C                   IF        %PARMS >= 2
     C                   EVAL      W = 'TWO'
     C                   ELSEIF    %PARMS = 1
     C                   EVAL      W = 'ONE'
     C                   ELSE
     C                   EVAL      W = 'NONE'
     C                   ENDIF
     C                   EVAL      R = %CHAR(N) + ' ' + %TRIM(W)
     C     R             DSPLY
     C                   SETON                                        LR
