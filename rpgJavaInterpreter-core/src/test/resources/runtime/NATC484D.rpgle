      * NATC484D: called by NATIVE484 with two data structures: factor 2
      * of its *ENTRY PARM lines gives back DSX for both of them.
      * RPG notes: see NATC484A.
     D DSA             DS
     D  PA1                          10
     D  PA2                           7  0
     D DSB             DS
     D  PB1                          10
     D  PB2                           7  0
     D DSX             DS
     D  PX1                          10
     D  PX2                           7  0
     C     *ENTRY        PLIST
     C                   PARM      DSX           DSA
     C                   PARM      DSX           DSB
     C                   EVAL      PX2 = 1
     C                   SETON                                        LR
