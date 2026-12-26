      * NATIVE494: RESET in a program run more than once, each time with
      * other parameters (NATC494). Run by runtime/NativeRuntimeTest
      * (resetOfAProgramRunAgain) on both runtimes.
      * RPG notes: fixed format, D = declarations, C = code. CALL runs
      * another program and PARM passes it a variable, by reference;
      * SETON LR = end of program.
     D TXT             S              5
     D NUM             S              5  2
     D STR             DS
     D  S1                            3
     D  S2                            3  0
     D ARR             S              2    DIM(3)
     D MODE            S              2
      * First run: NATC494 is compiled by the native runtime here, and it
      * ends with LR, so that the next run initializes its variables again
     C                   EVAL      TXT = 'ONE'
     C                   EVAL      NUM = 1.25
     C                   EVAL      S1 = 'AAA'
     C                   EVAL      S2 = 111
     C                   EVAL      ARR(1) = 'A1'
     C                   EVAL      ARR(2) = 'A2'
     C                   EVAL      ARR(3) = 'A3'
     C                   EVAL      MODE = 'LR'
     C                   EXSR      RUN
      * Second run: RESET must give these values, not the ones above. It
      * ends with RT: the program keeps its state
     C                   EVAL      TXT = 'TWO'
     C                   EVAL      NUM = -2.5
     C                   EVAL      S1 = 'BBB'
     C                   EVAL      S2 = 222
     C                   EVAL      ARR(1) = 'B1'
     C                   EVAL      ARR(2) = 'B2'
     C                   EVAL      ARR(3) = 'B3'
     C                   EVAL      MODE = 'RT'
     C                   EXSR      RUN
      * Third run, after RT: the variables are not initialized again
     C                   EVAL      TXT = 'THREE'
     C                   EVAL      NUM = 3
     C                   EVAL      S1 = 'CCC'
     C                   EVAL      S2 = 333
     C                   EVAL      ARR(1) = 'C1'
     C                   EVAL      ARR(2) = 'C2'
     C                   EVAL      ARR(3) = 'C3'
     C                   EVAL      MODE = 'LR'
     C                   EXSR      RUN
     C                   SETON                                        LR
      * Runs NATC494 with the variables set above
     C     RUN           BEGSR
     C                   CALL      'NATC494'
     C                   PARM                    TXT
     C                   PARM                    NUM
     C                   PARM                    STR
     C                   PARM                    ARR
     C                   PARM                    MODE
     C                   ENDSR
