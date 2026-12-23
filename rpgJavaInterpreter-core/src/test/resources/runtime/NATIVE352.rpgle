      * NATIVE352: RETURN without a value, which ends a procedure without a
      * value, run by NativeRuntimeTest.returnWithoutValue, which expects the
      * same output on both runtimes, all of it run natively. The
      * parameters passed by reference give their values back after a
      * RETURN too, as at the end of the procedure.
      *
      * RPG notes: see NATIVE347. SELECT/WHEN/OTHER/ENDSL = switch; EXSR =
      * call of a subroutine (BEGSR ... ENDSR, inside the procedure); DO n
      * ... ENDDO = loop n times; *INRT = the RT indicator, which RETURN
      * sets on in a program (not in a procedure); *INLR = the LR
      * indicator.
     DA                S              5  0
     DNA               S              5  0 DIM(3)
     DR                S            100    VARYING
     DPSEL             PR
     DpN                              5  0
     DPLOOP            PR
     DpA                              5  0 DIM(3)
     DpN                              5  0
      * PSEL with 1 (RETURN at once, 1), 2 (doubled, then + 1000: 1004),
      * 3 (a subroutine multiplies by 3 and returns, 9), 4 (+ 10 then
      * RETURN in the subroutine before its last line, 14): 1 1004 9 14
     C                   EVAL      A = 1
     C                   CALLP     PSEL(A)
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      A = 2
     C                   CALLP     PSEL(A)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C                   EVAL      A = 3
     C                   CALLP     PSEL(A)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C                   EVAL      A = 4
     C                   CALLP     PSEL(A)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C     R             DSPLY
      * PLOOP sets the elements of pA to 1, 2, ... and returns from inside
      * its loop at the element 2: the array is given back, pN is the
      * element reached. The end of a call leaves the indicators as they
      * are (jariko issue 1007): RETURN in a procedure does not set RT, LR
      * set on here stays on: 1 2 0 2 0 1
     C                   SETON                                        LR
     C                   CALLP     PLOOP(NA: A)
     C                   EVAL      R = %CHAR(NA(1)) + ' ' + %CHAR(NA(2))
     C                   EVAL      R = R + ' ' + %CHAR(NA(3))
     C                   EVAL      R = R + ' ' + %CHAR(A) + ' ' + %CHAR(*INRT)
     C                   EVAL      R = R + ' ' + %CHAR(*INLR)
     C     R             DSPLY
     C                   SETON                                        LR
      * PSEL: RETURN at once for 1; 2 doubled; 3 and 4 in subroutines
     PPSEL             B
     DPSEL             PI
     DpN                              5  0
     C                   SELECT
     C                   WHEN      pN = 1
     C                   RETURN
     C                   WHEN      pN = 2
     C                   EVAL      pN = pN * 2
     C                   WHEN      pN = 3
     C                   EXSR      TIMES3
     C                   OTHER
     C                   EXSR      PLUS10
     C                   ENDSL
     C                   EVAL      pN = pN + 1000
      * TIMES3: pN * 3, then RETURN: the + 1000 above is not run
     C     TIMES3        BEGSR
     C                   EVAL      pN = pN * 3
     C                   RETURN
     C                   ENDSR
      * PLUS10: pN + 10, then RETURN before the last line (+ 100)
     C     PLUS10        BEGSR
     C                   EVAL      pN = pN + 10
     C                   RETURN
     C                   EVAL      pN = pN + 100
     C                   ENDSR
     PPSEL             E
      * PLOOP: pA(K) = K for K from 1, RETURN when K = 2 (pN = K)
     PPLOOP            B
     DPLOOP            PI
     DpA                              5  0 DIM(3)
     DpN                              5  0
     DK                S              5  0
     C                   EVAL      K = 1
     C                   DO        3
     C                   EVAL      pA(K) = K
     C                   IF        K = 2
     C                   EVAL      pN = K
     C                   RETURN
     C                   ENDIF
     C                   EVAL      K = K + 1
     C                   ENDDO
     C                   EVAL      pN = 99
     PPLOOP            E
