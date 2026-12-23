      * jariko #1014: a program with an activation group of its own, called by
      * IBMI1014A. Ibmi1014Test makes it fail with a Java Error.
      * RPG notes: H = program options; SETON LR = end of program.
     H DFTACTGRP(*NO) ACTGRP('B1014')
      * Ends at once: the failure is raised by the test when it starts
     C                   SETON                                        LR
