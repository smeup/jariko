      * NATIVE135: EVAL into elements of an array of varying strings, and
      * those elements read back, in loops, in the main program and in a
      * procedure. Run by NativeRuntimeTest.varyingArrayElements, which
      * expects the same output on both runtimes (expected values in the
      * comments) and checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 = 5 characters, 10I 0 = integer; DIM(n) = array of n
      * elements; VARYING = string of varying length: an element holds
      * only what was assigned to it, trailing blanks included); C = code;
      * P ... B and P ... E = start and end of a procedure, whose D lines
      * are its own (local) data; PR = its prototype, PI = its interface.
      * EVAL = assignment; A + B of strings = concatenation, where a
      * varying A loses its trailing blanks first; %SUBST(S:P:L) = L
      * characters of S from position P; DO n I ... ENDDO = loop with I
      * from 1 to n; IF ... ENDIF = condition; CALLP = call of a
      * procedure; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DVAR              S              5    DIM(3) VARYING
     DI                S             10I 0
     DN                S             10I 0
     DR                S             50    VARYING
     DFILL             PR
      * 1. In a loop, VAR(I) gets 3 characters of 'A  BB CCC': 'A  ',
      * 'BB ', 'CCC' (varying: the blanks are kept); each element + '|'
      * loses them, as the element is varying. Expected: A|BB|CCC|
     C                   DO        3             I
     C                   EVAL      VAR(I) = %SUBST('A  BB CCC':I * 3 - 2:3)
     C                   ENDDO
     C                   DO        3             I
     C                   EVAL      R = R + (VAR(I) + '|')
     C                   ENDDO
     C     R             DSPLY
      * 2. A value longer than the element is cut to 5 characters, and
      * the old runtime then stores it as not varying: its blanks stay
      * ('AB   '). An empty value gives an empty element, a shorter one
      * stays varying. Expected: AB   ||XY|
     C                   EVAL      VAR(1) = 'AB   XYZ'
     C                   EVAL      VAR(2) = ''
     C                   EVAL      VAR(3) = 'XY  '
     C                   EVAL      R = ''
     C                   DO        3             I
     C                   EVAL      R = R + (VAR(I) + '|')
     C                   ENDDO
     C     R             DSPLY
      * 3. Elements compared in a loop: the number of elements equal to
      * '' (VAR(2)) and to 'XY' (VAR(3), which holds 'XY  ': its trailing
      * blanks do not count). Expected: 1 1
     C                   EVAL      N = 0
     C                   DO        3             I
     C                   IF        VAR(I) = ''
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      N = 0
     C                   DO        3             I
     C                   IF        VAR(I) = 'XY'
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
      * 4. FILL writes the elements in a procedure (see below).
      * Expected: Z|ZZ|ZZZ|
     C                   CALLP     FILL()
     C                   EVAL      R = ''
     C                   DO        3             I
     C                   EVAL      R = R + (VAR(I) + '|')
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
      * FILL: in a loop, VAR(J) gets the local S, which grows by one 'Z'
      * at each step: 'Z', 'ZZ', 'ZZZ'.
     PFILL             B
     DFILL             PI
     DJ                S             10I 0
     DS                S             10    VARYING
     C                   DO        3             J
     C                   EVAL      S = S + 'Z'
     C                   EVAL      VAR(J) = S
     C                   ENDDO
     PFILL             E
