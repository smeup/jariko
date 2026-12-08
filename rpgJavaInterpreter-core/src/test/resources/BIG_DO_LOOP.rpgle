      * Endless loop, stopped only by an interrupt of the thread that
      * runs it. Used by InterpreterTest:
      * - executeBIG_DO_LOOP waits for the DSPLY below, which tells that
      *   the loop is starting, then interrupts the thread and expects an
      *   InterruptedException. The loop never ends on its own, so the
      *   result does not depend on how fast the host is.
      * - shouldStopWhenInterruptRequestedOnBlockingOperations, directly
      *   and through CALLEE_ERROR.
      * It must stay out of the tests that run every program to its end.
      * RPG notes: fixed format, D = declarations, C = code,
      * DSPLY = displayed output, DOW = loop while the condition is true.
     V* ==============================================================
     D* 20/11/24  nn.mm author
     V* ==============================================================

     D MSG             S              7    INZ('STARTED')
     D $1              S             10  0 INZ(1)

      * Tells the test that the loop is starting
     C     MSG           DSPLY
      * $1 is always 1: the loop ends only when the thread is interrupted
     C                   DOW       $1 = 1
     C                   EVAL      $1 = 1
     C                   ENDDO
     C                   SETON                                        LR
