      * NATIVE475: what a called program changes in its caller other
      * than through the values the PARM lines give back, which the
      * native runtime reads again after the call (it reads again only
      * what was stored in its symbol table or changed in place). Run by
      * NativeRuntimeTest.callsChangingTheCaller (the same output with the
      * native runtime on and off).
      * RPG notes: see NATIVE473. NATJ475 is a Java program the test
      * provides: with the MODE it is passed it reaches the variables of
      * this program through the program stack (as kokos does) and
      * 1 stores 1000 more in A, 2 changes the value of S in place,
      * 3 stores 'SETBYJAVA' in T, 4 changes nothing, 5 changes S in place
      * and fails, 6 stores 7 in A and fails, 7 changes the varying V in
      * place, 8 is told at its call. CALL 'NAME' with 99 in the indicator
      * columns: when the program fails, 99 is set on and this one goes on.
     D A               S              7  0 INZ(1)
     D S               S             10    INZ('START')
     D T               S             10    INZ('TSTART')
     D V               S             10    VARYING INZ('VAR')
     D MODE            S              1  0
     D K               S              5  0
     D I               S              5  0
     D DS1             DS
     D  DSA                    1      3    INZ('AAA')
     D  DSB                    4      6    INZ('BBB')
     D ARR             S              3    DIM(3) INZ('ARR')
     D Msg             S             60
      * A program that changes nothing: expected 1 START TSTART VAR 0
     C                   EVAL      MODE = 4
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   EXSR      SHOW
      * A stored through the program stack: expected 1001
     C                   EVAL      MODE = 1
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   EXSR      SHOW
      * S changed in place: expected INPLACE
     C                   EVAL      MODE = 2
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   EXSR      SHOW
      * T stored: expected SETBYJAVA
     C                   EVAL      MODE = 3
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   EXSR      SHOW
      * V changed in place: expected VARIN
     C                   EVAL      MODE = 7
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   EXSR      SHOW
      * A loop of calls of an RPG program that only counts its runs in
      * K, with A and S changed before each call: expected 1004 LOOP, K 3
     C                   FOR       I = 1 TO 3
     C                   EVAL      A = A + 1
     C                   EVAL      S = 'LOOP'
     C                   CALL      'NATC475A'
     C                   PARM                    K
     C                   ENDFOR
     C                   EXSR      SHOW
      * Failing calls (the test also keeps them on the old runtime): S
      * changed in place and A stored before the failure stay changed
     C                   EVAL      MODE = 5
     C                   CALL      'NATJ475'                            99
     C                   PARM                    MODE
     C     *IN99         DSPLY
     C                   EXSR      SHOW
     C                   SETOFF                                       99
     C                   EVAL      MODE = 6
     C                   CALL      'NATJ475'                            99
     C                   PARM                    MODE
     C     *IN99         DSPLY
     C                   EXSR      SHOW
      * A data structure passed whole and an array element (the test also
      * leaves these calls to the old runtime): NATC475B and NATC475C
      * fill them with X and Z. Expected XXX XXX and ZZZ, then A again 1
      * more
     C                   CALL      'NATC475B'
     C                   PARM                    DS1
     C                   CALL      'NATC475C'
     C                   PARM                    ARR(2)
     C                   EVAL      A = A + 1
     C                   EVAL      Msg = DSA + ' ' + DSB + ' ' + ARR(2)
     C     Msg           DSPLY
     C                   EXSR      SHOW
      * A failing call with neither an indicator nor (E), in a MONITOR
      * (try/catch): with MODE 8 NATJ475 stores 500 in A, then fails with
      * an error ON-ERROR catches. The 500 is seen: expected 510 CAUGHT
     C                   EVAL      MODE = 8
     C                   MONITOR
     C                   CALL      'NATJ475'
     C                   PARM                    MODE
     C                   ON-ERROR
     C                   EVAL      A = A + 10
     C                   EVAL      S = 'CAUGHT'
     C                   ENDMON
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW shows A, S, T, V and K on one line
     C     SHOW          BEGSR
     C                   EVAL      Msg = %CHAR(A) + ' ' + %TRIM(S) + ' ' +
     C                                   %TRIM(T) + ' ' + V + ' ' +
     C                                   %CHAR(K)
     C     Msg           DSPLY
     C                   ENDSR
