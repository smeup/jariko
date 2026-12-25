      * NATIVE271: VARYING string fields of QUALIFIED data structures (DS.FIELD)
      * read in expressions, run by NativeRuntimeTest.
      * varyingQualifiedFieldsRead, which expects the same output on both
      * runtimes and checks that no statement of the main program runs on the
      * old runtime (but CALLP RP, when the test keeps CALLP inside procedures
      * there). Such a field keeps its length in the data structure (issue #971,
      * as on IBM i): it reads as the value assigned to it, trailing blanks
      * included.
      *
      * RPG notes: fixed format, D = declarations (S = standalone variable;
      * 8 = a string of 8 characters, 5 0 = a number of 5 digits, none
      * decimal; VARYING = a string whose length changes; DS = data
      * structure, the lines under it its fields; QUALIFIED = its fields are
      * named DS.FIELD; LIKEDS(QD) = a second structure with the fields of
      * QD and its own storage), C = code. EVAL = assignment; + of strings
      * joins them; %CHAR = number as text; %LEN = length; %TRIM = without
      * blanks at both ends; DO = counted loop; IF ... ENDIF = condition;
      * DSPLY = displayed output (what the test checks); SETON LR = end. P
      * ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface; CALLP = call; RETURN = the value of
      * the procedure).
     DQD               DS                  QUALIFIED
     D  S                             4
     D  V                             8    VARYING
     DQL               DS                  LIKEDS(QD)
     DR                S             80    VARYING
     DA                S              8
     DK                S              5  0
     DI                S              5  0
     DRD               PR             5  0
     DRP               PR
     DNC               PR             5  0
     DNOP              PR
      * In a loop: QD.V ' ab  ' reads ' ab  ' (length 5), QL.V
      * *BLANKS reads 8 blanks (length 8); joined, trimmed, copied into
      * the fixed A and compared (= ignores trailing blanks):
      * [ ab  ][        ][ab][ ab     ] 5 8 eq
     C                   DO        2             I
     C                   EVAL      QD.V = ' ab  '
     C                   EVAL      QL.V = *BLANKS
     C                   EVAL      R = '[' + QD.V + '][' + QL.V + ']['
     C                             + %TRIM(QD.V) + ']'
     C                   EVAL      A = QD.V
     C                   EVAL      K = %LEN(QD.V) + %LEN(QL.V) * 0
     C                   EVAL      R = R + '[' + A + '] ' + %CHAR(K) + ' '
     C                             + %CHAR(%LEN(QL.V))
     C                   IF        QD.V = ' ab'
     C                   EVAL      R = R + ' eq'
     C                   ENDIF
     C                   ENDDO
     C     R             DSPLY
      * QD.V gets a value with a blank inside, QD.S follows it:
      * x y|abcd|abcd x y
     C                   EVAL      QD.V = 'x y'
     C                   EVAL      QD.S = 'abcd'
     C                   EVAL      R = QD.V + '|' + QD.S + '|' + QD.S + ' ' +
     C                             QD.V
     C     R             DSPLY
      * RD, called from the main program, reads QD.V of the program
      * into R and returns its length: <x y> 3
     C                   EVAL      K = RD()
     C                   EVAL      R = R + ' ' + %CHAR(K)
     C     R             DSPLY
      * RP, which has its own QD, calls RD: RD still reads the QD of
      * the program; R gets RP's own QD too: <x y> loc
     C                   CALLP     RP()
     C     R             DSPLY
      * NC, which has its own QD too, calls RD (in an expression):
      * <x y> nc  3
     C                   EVAL      K = NC()
     C     R             DSPLY
     C                   SETON                                        LR
      * RD: R gets QD.V of the program between < and >; returns its
      * length
     PRD               B
     DRD               PI             5  0
     C                   EVAL      R = '<' + QD.V + '>'
     C                   RETURN    %LEN(QD.V)
     PRD               E
      * RP: its own QD, then RD; R gets RP's QD after RD's text. NOP (by CALLP)
      * does nothing; RP runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DQD               S              3    INZ('loc')
     C                   CALLP     RD()
     C                   EVAL      R = R + ' ' + QD
     C                   CALLP     NOP()
     PRP               E
      * NC: its own QD, then RD in an expression; R gets NC's QD and
      * the length RD returned
     PNC               B
     DNC               PI             5  0
     DQD               S              3    INZ('nc')
     DX                S              5  0
     C                   EVAL      X = RD()
     C                   EVAL      R = R + ' ' + QD + ' ' + %CHAR(X)
     C                   RETURN    X
     PNC               E
     PNOP              B
     DNOP              PI
     PNOP              E
