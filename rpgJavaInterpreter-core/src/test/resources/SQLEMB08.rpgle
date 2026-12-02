      * Called twice by db/SQLEMB09. Same as SQLEMB07 but with CLOSQLCSR =
      * *ENDACTGRP, the default: the open cursor survives the end of the
      * program and lives until the execution context ends (the activation
      * group, in RPG terms). The second call finds it still open: SQLCODE
      * -502.
      * See db/SQLEMB01.rpgle for notes on reading RPG.

     D MSG             S             60A
     D XV              S             10A

     C/EXEC SQL
     C+ SET OPTION CLOSQLCSR = *ENDACTGRP
     C/END-EXEC
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR SELECT V FROM SQLEMB07T
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'ENDACTGRP OPEN ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   SETON                                          LR
