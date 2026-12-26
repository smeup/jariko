      * NATC489A: called by NATIVE489 with (E), it fails: it closes a
      * file that does not exist, without (E).
      * RPG notes: see NATIVE489.
     C                   CLOSE     NOFILE
     C                   SETON                                        LR
