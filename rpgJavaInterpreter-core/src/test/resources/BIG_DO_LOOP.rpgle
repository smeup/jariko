     V* ==============================================================
     D* 20/11/24  nn.mm author
     V* ==============================================================

      * Loop which is meant to be interrupted by the Java test (see
      * InterpreterTest.executeBIG_DO_LOOP): it must never end by itself,
      * so END is far more iterations than the interpreter runs in the
      * time the test waits before interrupting the thread.
      * D = declarations: END is the loop limit, $1 counts the iterations
      * between two DSPLY (output) lines.
     D END             S             10  0 INZ(2000000000)
     D $1              S             10  0 INZ(1)



     C      1            DO        END           COUNTER          10 0
     C     100000        IFEQ      $1
     C                   EVAL      $1=0
     C     COUNTER       DSPLY
     C                   ENDIF
     C                   EVAL      $1=$1+1
     C                   ENDDO
