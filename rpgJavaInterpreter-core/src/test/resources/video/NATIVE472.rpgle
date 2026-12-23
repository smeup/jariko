      * Checks EXFMT run natively: the old runtime gives the fields of
      * the display record (STR, INT, DEC and SUBF of the record FMT1 of
      * video/metadata/NATV472.dspf) to the onExfmt callback of the test
      * with the values of the variables of their names, then assigns to
      * the variables the fields the callback gives back. Run by
      * NativeVideoTest, whose callback adds 1 to INT and DEC, appends the
      * number of the call to STR, and gives back SUBF (a subfield of the
      * data structure DS1) and EXTRA (a variable that is not in the
      * record): see NativeVideoTest.
      * RPG notes: F ... WORKSTN = a display file, E = its fields become
      * variables of the program; D = declarations (DS = a data
      * structure, its subfields given by their positions, S = a
      * standalone variable); C = code; EXFMT = show the record and wait
      * for the answer of the user (here the callback); FOR/ENDFOR = a
      * loop; 99 or N99 before an operation = run it only when the
      * indicator 99 is on, or off; DSPLY = the output the test asserts
      * on, SETON LR = end of program.
     FNATV472   CF   E             WORKSTN USROPN
     D DS1             DS
     D  SUBF                   1      5
     D  REST                   6     10
     D EXTRA           S              5  0
     D I               S              3  0
     D MSG             S             80
      * 1. EXFMT in a loop, the fields changed natively before each one.
      * Expected: "1 abc123 43 4.25 SF3  TAIL  3"
     C                   EVAL      STR = 'ABC'
     C                   EVAL      INT = 10
     C                   EVAL      DEC = 1.25
     C                   EVAL      REST = 'TAIL'
     C                   FOR       I = 1 TO 3
     C                   EVAL      INT = INT + 10
     C                   EXFMT     FMT1
     C                   ENDFOR
     C                   EVAL      MSG = '1 ' + %TRIM(STR) + ' '
     C                              + %CHAR(INT) + ' ' + %CHAR(DEC) + ' '
     C                              + DS1 + ' ' + %CHAR(EXTRA)
     C                   DSPLY                   MSG
      * 2. EXFMT conditioned by an indicator: the one with 99 on does not
      * run (99 is off), the one with 99 off does.
      * Expected: "2 abc1234 44 5.25 SF4  TAIL  4"
     C   99              EXFMT     FMT1
     C  N99              EXFMT     FMT1
     C                   EVAL      MSG = '2 ' + %TRIM(STR) + ' '
     C                              + %CHAR(INT) + ' ' + %CHAR(DEC) + ' '
     C                              + DS1 + ' ' + %CHAR(EXTRA)
     C                   DSPLY                   MSG
     C                   SETON                                        LR
