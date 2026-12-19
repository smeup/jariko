      * NATIVE244: EVAL ARR(I) += x with I out of the string array (4
      * of 3 elements), where x calls a procedure. Run by
      * NativeRuntimeTest.evalPlusWithCallIntoStringElementOutOfRange,
      * which expects the same output on both runtimes: the old runtime
      * reads the element before it calls TAG, so the read fails, TAG
      * is never called and N stays 0 (natively the call would come
      * first). MONITOR catches the error and shows N.
      *
      * RPG notes: D = declarations (DIM(n) = array of n elements; 5 =
      * a string of 5 characters, VARYING = like a Java String; 5 0 = a
      * number of 5 digits), C = code; EVAL = assignment, + joins
      * strings; MONITOR ... ON-ERROR ... ENDMON = try ... catch; DSPLY =
      * displayed output; SETON LR = end of program. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype,
      * PI = its interface, VALUE = a parameter passed by value,
      * RETURN = its value).
     DVA               S              5    DIM(3) VARYING
     DI                S              5  0 INZ(3)
     DN                S              5  0
     DTAG              PR             2    VARYING
     DpS                              1    VALUE
      * Expected: x1, then N = 1 after the failed statement
     C                   EVAL      VA(I) += TAG('x')
     C     VA(3)         DSPLY
     C                   EVAL      I = I + 1
     C                   MONITOR
     C                   EVAL      VA(I) += TAG('y')
     C                   ON-ERROR
     C     N             DSPLY
     C                   ENDMON
     C                   SETON                                        LR
      * TAG: counts the call, returns the text and the count
     PTAG              B
     DTAG              PI             2    VARYING
     DpS                              1    VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pS + %CHAR(N)
     PTAG              E
