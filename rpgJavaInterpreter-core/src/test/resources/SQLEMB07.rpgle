      * Called twice by db/SQLEMB09. It opens the cursor C1 and does not close
      * it. SET OPTION CLOSQLCSR = *ENDMOD asks to close the cursors when the
      * program ends, so the second call can open it again (SQLCODE 0).
      * Compare with SQLEMB08.
      * See db/SQLEMB01.rpgle for notes on reading RPG.

     D MSG             S             60A
     D XV              S             10A

     C/EXEC SQL
     C+ SET OPTION CLOSQLCSR = *ENDMOD
     C/END-EXEC
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR SELECT V FROM SQLEMB07T
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'ENDMOD OPEN ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   SETON                                          LR
