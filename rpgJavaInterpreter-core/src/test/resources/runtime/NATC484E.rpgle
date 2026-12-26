      * NATC484E: called twice by NATIVE484 with a data structure: at the
      * first call it moves it to DSK (which gets its very bytes), and
      * gives back DSK, also at the second call. It ends with RETURN, so
      * it keeps its variables from call to call.
      * RPG notes: see NATC484A.
     D DSA             DS
     D  PA1                          10
     D  PA2                           7  0
     D DSK             DS
     D  PK1                          10
     D  PK2                           7  0
     D TIMES           S              5  0
     C     *ENTRY        PLIST
     C                   PARM      DSK           DSA
     C                   EVAL      TIMES = TIMES + 1
     C                   IF        TIMES = 1
     C                   CALL      'NATC484Z'
     C                   PARM      DSA           DSK
     C                   ENDIF
     C                   RETURN
