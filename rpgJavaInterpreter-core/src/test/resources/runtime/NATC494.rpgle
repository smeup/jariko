      * NATC494: RESET of the variables that receive the parameters, called
      * by NATIVE494 more than once (see there for the test).
      * RPG notes: *ENTRY PLIST = the parameters of the program; the value
      * of the result field (on the right) is copied to factor 1 (on the
      * left) when the program starts. RESET = back to the value the
      * variable had once the program was initialized: here, the one the
      * parameter gave it at this run. DSPLY = the output the test asserts
      * on; EXSR/BEGSR = call of a subroutine; P = a procedure (a method).
     D RTXT            S              5
     D RNUM            S              5  2
     D RSTR            DS
     D  R1                            3
     D  R2                            3  0
     D RARR            S              2    DIM(3)
     D PTXT            S              5
     D PNUM            S              5  2
     D PSTR            DS
     D  P1                            3
     D  P2                            3  0
     D PARR            S              2    DIM(3)
     D MODE            S              2
     D OUT             S             50
     D RESETG          PR
     D RESETP          PR            20
     D  T                             5    VALUE
     D  N                             5  2 VALUE
     C     *ENTRY        PLIST
     C     RTXT          PARM                    PTXT
     C     RNUM          PARM                    PNUM
     C     RSTR          PARM                    PSTR
     C     RARR          PARM                    PARR
     C                   PARM                    MODE
      * In the main program: a string, a number, a data structure, an array
     C                   EXSR      CHANGE
     C                   RESET                   RTXT
     C                   RESET                   RNUM
     C                   RESET                   RSTR
     C                   RESET                   RARR
     C                   EVAL      OUT = 'MAIN'
     C                   EXSR      SHOW
      * In a procedure the native runtime runs: variables of the program
     C                   EXSR      CHANGE
     C                   CALLP     RESETG()
     C                   EVAL      OUT = 'PROC'
     C                   EXSR      SHOW
      * In a procedure the old runtime runs: its parameters, whose values
      * to go back to change at every call, and a variable of its own
     C                   EVAL      OUT = RESETP(RTXT:RNUM)
     C     OUT           DSPLY
     C                   EVAL      OUT = RESETP('AGAIN':9.75)
     C     OUT           DSPLY
      * The parameter itself: RESET gives what the caller passed
     C                   EVAL      PTXT = 'ZZZZZ'
     C                   RESET                   PTXT
     C                   EVAL      OUT = 'PARM ' + PTXT
     C     OUT           DSPLY
      * LR: the next run initializes the variables; RT: it finds them
     C                   IF        MODE = 'RT'
     C                   SETON                                        RT
     C                   ELSE
     C                   SETON                                        LR
     C                   ENDIF
      * Gives every variable another value
     C     CHANGE        BEGSR
     C                   EVAL      RTXT = 'XXXXX'
     C                   EVAL      RNUM = 999.99
     C                   EVAL      R1 = 'XXX'
     C                   EVAL      R2 = 999
     C                   EVAL      RARR(1) = 'X1'
     C                   EVAL      RARR(2) = 'X2'
     C                   EVAL      RARR(3) = 'X3'
     C                   ENDSR
      * Shows them after the tag in OUT
     C     SHOW          BEGSR
     C                   EVAL      OUT = %TRIM(OUT) + ' ' + RTXT + ' '
     C                             + %CHAR(RNUM) + ' ' + R1 + %CHAR(R2)
     C                   EVAL      OUT = %TRIM(OUT) + ' '
     C                             + RARR(1) + RARR(2) + RARR(3)
     C     OUT           DSPLY
     C                   ENDSR
      * RESETG: resets the variables of the program
     P RESETG          B
     D RESETG          PI
     C                   RESET                   RTXT
     C                   RESET                   RNUM
     C                   RESET                   RSTR
     C                   RESET                   RARR
     P RESETG          E
      * RESETP: resets its own data. The loop makes the native runtime
      * compile the procedure, once, though the old runtime runs it
     P RESETP          B
     D RESETP          PI            20
     D  T                             5    VALUE
     D  N                             5  2 VALUE
     D LOC             S              3  0 INZ(5)
     D I               S              3  0
     D RES             S             20
     C                   FOR       I = 1 TO 2
     C                   EVAL      T = '?????'
     C                   EVAL      N = 0
     C                   EVAL      LOC = LOC + 10
     C                   RESET                   T
     C                   RESET                   N
     C                   RESET                   LOC
     C                   ENDFOR
     C                   EVAL      RES = T + ' ' + %CHAR(N) + ' '
     C                             + %CHAR(LOC)
     C                   RETURN    RES
     P RESETP          E
