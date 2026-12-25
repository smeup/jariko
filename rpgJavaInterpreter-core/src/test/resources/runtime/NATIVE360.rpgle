      * NATIVE360: calls that leave out *NOPASS parameters, run by
      * NativeRuntimeTest.noPassParameters, which expects the same output
      * on both runtimes and checks which statements run on the old
      * runtime. %PARMS gives the number of arguments of the running call;
      * the old runtime gives a parameter left out its blank value (zero,
      * an empty varying string), read without an error, and gives nothing
      * back to it.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * 5 0 = 5 digits, no decimals; a length alone = a string of that
      * length, VARYING = of variable length); C = code. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype, PI =
      * its interface, a parameter line below them: no keyword = by
      * reference, VALUE = by value, OPTIONS(*NOPASS) = may be left out).
      * EVAL = assignment; RETURN = the value of the procedure; CALLP =
      * call of a procedure; IF/ENDIF; %PARMS = the number of arguments
      * passed; %CHAR = number as text; %LEN = length; 'A' + B = text A
      * followed by B; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DB                S              5  0
     DX                S              5  0
     DY                S              5  0
     DS                S             10    VARYING
     DR                S             60    VARYING
     DPNOP             PR
     DpA                              5  0 VALUE
     DpB                              5  0 OPTIONS(*NOPASS)
     DpS                             10    VARYING OPTIONS(*NOPASS)
     DPREC             PR             5  0
     DpN                              5  0 VALUE
     DpM                              5  0 VALUE OPTIONS(*NOPASS)
      * PNOP adds to R %PARMS, pB and pS between bars with its length,
      * then adds 1 to pB and z to pS when they are passed. B = 5, S = ab;
      * left out again after a call that passed them, they are blank:
      * R 1:0||0 2:5||0 3:6|ab|2 1:0||0 7abz
     C                   EVAL      R = 'R'
     C                   EVAL      B = 5
     C                   EVAL      S = 'ab'
     C                   CALLP     PNOP(1)
     C                   CALLP     PNOP(1: B)
     C                   CALLP     PNOP(1: B: S)
     C                   CALLP     PNOP(1)
     C                   EVAL      R = R + ' ' + %CHAR(B) + S
     C     R             DSPLY
      * PREC (recursive) with 1 argument: 100 + PREC(1: 7), which gives
      * 20 + PREC(0), which gives its %PARMS, 1: 121; PREC(0: 5) gives
      * 2. Output: 121 2
     C                   EVAL      X = PREC(2)
     C                   EVAL      Y = PREC(0: 5)
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y)
     C     R             DSPLY
     C                   SETON                                        LR
      * PNOP: R + %PARMS:pB|pS|%LEN(pS), then pB + 1 and pS + z when
      * passed
     PPNOP             B
     DPNOP             PI
     DpA                              5  0 VALUE
     DpB                              5  0 OPTIONS(*NOPASS)
     DpS                             10    VARYING OPTIONS(*NOPASS)
     C                   EVAL      R = R + ' ' + %CHAR(%PARMS) + ':'
     C                             + %CHAR(pB) + '|' + pS + '|'
     C                             + %CHAR(%LEN(pS))
     C                   IF        %PARMS >= 2
     C                   EVAL      pB = pB + 1
     C                   ENDIF
     C                   IF        %PARMS >= 3
     C                   EVAL      pS = pS + 'z'
     C                   ENDIF
     PPNOP             E
      * PREC: %PARMS for pN <= 0; else with 1 argument 100 +
      * PREC(pN - 1: 7), with 2 arguments 20 + PREC(pN - 1)
     PPREC             B
     DPREC             PI             5  0
     DpN                              5  0 VALUE
     DpM                              5  0 VALUE OPTIONS(*NOPASS)
     C                   IF        pN <= 0
     C                   RETURN    %PARMS
     C                   ENDIF
     C                   IF        %PARMS = 1
     C                   RETURN    %PARMS * 100 + PREC(pN - 1: 7)
     C                   ENDIF
     C                   RETURN    %PARMS * 10 + PREC(pN - 1)
     PPREC             E
