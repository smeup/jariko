      * NATIVE489: %ERROR after OPEN(E), CLOSE(E) and CALL(E) in a
      * procedure. Each procedure has a %ERROR of its own, off when it
      * starts: what it does does not change the %ERROR of the main
      * program, nor that of the procedure that calls it. MSG shows the
      * number of the case, what the procedure gives (its %ERROR, 1 or
      * 0), then the %ERROR of the main program after the call.
      * Run by NativeFileDBTest.errorOfFilesInProcedures on table
      * NATF457; NOFILE is a file that does not exist: the operations on
      * it fail; NATC489A is a program that fails.
      * RPG notes: see NATIVE457 and NATIVE463. (E) = the operation does
      * not end the program when it fails, it sets %ERROR on (and off
      * when it succeeds); OPEN and CLOSE = open and close a file; CALL =
      * call of another program; DO = loop.
     FNATF457   IF   E           K DISK
     FPRT489    O    F  132        PRINTER
     D MSG             S             52
     D G               S              3  0
     D PFINE           PR             1
     D PFAIL           PR             1
     D PCLOSE          PR             1
     D PQUIET          PR
     D  F                             1  0 VALUE
     D PPLAIN          PR             1
     D PMIX            PR             5
     D PNEST           PR             5
     D PREC            PR             5  0
     D  N                             1  0 VALUE
     D PLOOP           PR             3  0
     D POLD            PR             5
     D PGLOB           PR             1
     D PPRINT          PR             5
      * 1. %ERROR on in the main program, then a procedure whose
      * operations succeed. Expected: "1 0 1"
     C                   OPEN(E)   NOFILE
     C                   EVAL      MSG = '1 ' + PFINE()
     C                   EXSR      SHOW
      * 2. The same, the procedure that does not read %ERROR.
      * Expected: "2 1"
     C                   CALLP     PQUIET(1)
     C                   EVAL      MSG = '2'
     C                   EXSR      SHOW
      * 3. %ERROR off in the main program, then procedures whose
      * operations fail. Expected: "3 1 0", "4 1 0", "5 0"
     C                   OPEN(E)   NATF457
     C                   EVAL      MSG = '3 ' + PFAIL()
     C                   EXSR      SHOW
     C                   EVAL      MSG = '4 ' + PCLOSE()
     C                   EXSR      SHOW
     C                   CALLP     PQUIET(0)
     C                   EVAL      MSG = '5'
     C                   EXSR      SHOW
      * 6. An OPEN without (E) after one that failed does not change
      * %ERROR. Expected: "6 1 0"
     C                   EVAL      MSG = '6 ' + PPLAIN()
     C                   EXSR      SHOW
      * 7. CALL(E) and OPEN(E) set the same %ERROR. Expected: "7 1010 0"
     C                   EVAL      MSG = '7 ' + PMIX()
     C                   EXSR      SHOW
      * 8. A procedure that calls others, called twice: its %ERROR is off
      * again when the second call starts. Expected: "8 0110 0" twice
     C                   EVAL      MSG = '8 ' + PNEST()
     C                   EXSR      SHOW
     C                   EVAL      MSG = '8 ' + PNEST()
     C                   EXSR      SHOW
      * 9. A procedure that calls itself: each call has its own.
      * Expected: "9 101 0"
     C                   EVAL      MSG = '9 ' + %CHAR(PREC(3))
     C                   EXSR      SHOW
      * 10. In a loop: how many of 4 operations failed.
      * Expected: "10 2 0"
     C                   EVAL      G = PLOOP()
     C                   EVAL      MSG = '10 ' + %CHAR(G)
     C                   EXSR      SHOW
      * 11. A procedure the old runtime runs. Expected: "11 110 0"
     C                   EVAL      MSG = '11 ' + POLD()
     C                   EXSR      SHOW
      * 12. The %ERROR of the main program read before and after the
      * call, in the same expression, which stays on the old runtime (as
      * case 6 of NATIVE463). Expected: "12 0 1 0"
     C                   EVAL      MSG = '12 ' + %CHAR(%ERROR) + ' ' + PFAIL()
     C                   EXSR      SHOW
      * 13. %ERROR on in the main program again, after a CLOSE(E) that
      * fails. Expected: "13 1 1"
     C                   CLOSE(E)  NOFILE
     C                   EVAL      MSG = '13 ' + PFAIL()
     C                   EXSR      SHOW
      * 14. The procedure keeps its %ERROR in a variable of the program,
      * read after the call. Expected: "14 0 1"
     C                   EVAL      MSG = '14 ' + PGLOB()
     C                   EXSR      SHOW
      * 15. A printer file, which jariko does not open: %ERROR stays as
      * it was. Expected: "15 01 1", then "15 01 0"
     C                   CLOSE(E)  NOFILE
     C                   EVAL      MSG = '15 ' + PPRINT()
     C                   EXSR      SHOW
     C                   OPEN(E)   NATF457
     C                   EVAL      MSG = '15 ' + PPRINT()
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW: MSG with the %ERROR of the main program
     C     SHOW          BEGSR
     C                   IF        %ERROR
     C                   EVAL      MSG = %TRIM(MSG) + ' 1'
     C                   ELSE
     C                   EVAL      MSG = %TRIM(MSG) + ' 0'
     C                   ENDIF
     C     MSG           DSPLY
     C                   ENDSR
      * PFINE: a CLOSE and an OPEN that succeed. Gives 0
     PPFINE            B
     D PFINE           PI             1
     C                   CLOSE(E)  NATF457
     C                   OPEN(E)   NATF457
     C                   RETURN    %CHAR(%ERROR)
     PPFINE            E
      * PFAIL: an OPEN that fails. Gives 1
     PPFAIL            B
     D PFAIL           PI             1
     C                   OPEN(E)   NOFILE
     C                   IF        %ERROR
     C                   RETURN    '1'
     C                   ENDIF
     C                   RETURN    '0'
     PPFAIL            E
      * PCLOSE: a CLOSE that fails. Gives 1
     PPCLOSE           B
     D PCLOSE          PI             1
     C                   CLOSE(E)  NOFILE
     C                   RETURN    %CHAR(%ERROR)
     PPCLOSE           E
      * PQUIET: an operation whose %ERROR nobody reads: it succeeds
      * when F is 1, else it fails
     PPQUIET           B
     D PQUIET          PI
     D  F                             1  0 VALUE
     C                   IF        F = 1
     C                   OPEN(E)   NATF457
     C                   ELSE
     C                   CLOSE(E)  NOFILE
     C                   ENDIF
     PPQUIET           E
      * PPLAIN: an OPEN(E) that fails, then an OPEN that succeeds. Gives 1
     PPPLAIN           B
     D PPLAIN          PI             1
     C                   OPEN(E)   NOFILE
     C                   OPEN      NATF457
     C                   RETURN    %CHAR(%ERROR)
     PPPLAIN           E
      * PMIX: %ERROR after an OPEN that fails, an OPEN that succeeds, a
      * CALL that fails and a CLOSE that succeeds. Gives 1010
     PPMIX             B
     D PMIX            PI             5
     D R               S              5
     C                   OPEN(E)   NOFILE
     C                   EVAL      R = %CHAR(%ERROR)
     C                   OPEN(E)   NATF457
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   CALL(E)   'db/NATC489A'
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   CLOSE(E)  NATF457
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   OPEN(E)   NATF457
     C                   RETURN    R
     PPMIX             E
      * PNEST: its %ERROR (off at the start), that of PFAIL (on), its own
      * after an OPEN that fails and PFINE, that of PFINE. Gives 0110
     PPNEST            B
     D PNEST           PI             5
     D R               S              5
     D S               S              1
     D T               S              1
     C                   EVAL      S = PFAIL()
     C                   EVAL      R = %CHAR(%ERROR) + S
     C                   OPEN(E)   NOFILE
     C                   EVAL      T = PFINE()
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR) + T
     C                   RETURN    R
     PPNEST            E
      * PREC: an OPEN that fails when N is 1 or 3, then calls itself with
      * N - 1, and puts its own %ERROR as the last digit after what that
      * call gives. PREC(3) gives 0101 (N = 0, 1, 2, 3), as the number 101
     PPREC             B
     D PREC            PI             5  0
     D  N                             1  0 VALUE
     D R               S              5  0
     C                   IF        N = 1 OR N = 3
     C                   OPEN(E)   NOFILE
     C                   ELSE
     C                   OPEN(E)   NATF457
     C                   ENDIF
     C                   IF        N > 0
     C                   EVAL      R = PREC(N - 1)
     C                   EVAL      R = R * 10
     C                   ENDIF
     C                   IF        %ERROR
     C                   EVAL      R = R + 1
     C                   ENDIF
     C                   RETURN    R
     PPREC             E
      * PLOOP: 4 operations, the odd ones fail. Gives 2
     PPLOOP            B
     D PLOOP           PI             3  0
     D I               S              3  0
     D K               S              3  0
     C                   DO        2             I
     C                   CLOSE(E)  NOFILE
     C                   IF        %ERROR
     C                   EVAL      K = K + 1
     C                   ENDIF
     C                   CLOSE(E)  NATF457
     C                   IF        %ERROR
     C                   EVAL      K = K + 1
     C                   ENDIF
     C                   ENDDO
     C                   OPEN(E)   NATF457
     C                   RETURN    K
     PPLOOP            E
      * POLD: a file statement on DESTST, a field of the file which is
      * also the name of its own variable, is left to the old runtime,
      * and so all the procedure: %ERROR after an OPEN and a CLOSE that
      * fail, and an OPEN that succeeds. Gives 110
     PPOLD             B
     D POLD            PI             5
     D DESTST          S             40
     D R               S              5
     D I               S              3  0
     C                   READ      NATF457
     C                   DO        1             I
     C                   OPEN(E)   NOFILE
     C                   EVAL      R = %CHAR(%ERROR)
     C                   CLOSE(E)  NOFILE
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   OPEN(E)   NATF457
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   ENDDO
     C                   RETURN    R
     PPOLD             E
      * PGLOB: its %ERROR kept in G. Gives 0
     PPGLOB            B
     D PGLOB           PI             1
     C                   OPEN(E)   NATF457
     C                   EVAL      G = 0
     C                   IF        %ERROR
     C                   EVAL      G = 1
     C                   ENDIF
     C                   RETURN    %CHAR(G)
     PPGLOB            E
      * PPRINT: %ERROR after an OPEN of the printer file that follows one
      * that succeeds, then one that fails. Gives 01
     PPPRINT           B
     D PPRINT          PI             5
     D R               S              5
     C                   OPEN(E)   NATF457
     C                   OPEN(E)   PRT489
     C                   EVAL      R = %CHAR(%ERROR)
     C                   OPEN(E)   NOFILE
     C                   OPEN(E)   PRT489
     C                   EVAL      R = %TRIM(R) + %CHAR(%ERROR)
     C                   RETURN    R
     PPPRINT           E
