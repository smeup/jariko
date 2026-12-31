      * %SUBST of a procedure result, SUBST with (E) and (P), checked on IBM i (jariko #1106).
      * Out of the range of the declared result (IBM i: status 100) is not checked here.
     D K               S              3  0
     D S               S             10    INZ('ABCDEFGHIJ')
     D X               S             10
     D R               S             20    VARYING
     D W               S             52
     D FIX             PR            10
     D VAR             PR            10    VARYING
     C                   MONITOR
     C                   EVAL      R = %SUBST(FIX():1:5)
     C                   EVAL      W = 'F1 [' + R + ']'
     C                   ON-ERROR  00100
     C                   EVAL      W = 'F1 E100'
     C                   ON-ERROR
     C                   EVAL      W = 'F1 EOTH'
     C                   ENDMON
     C     W             DSPLY
     C                   MONITOR
     C                   EVAL      R = %SUBST(FIX():9:2)
     C                   EVAL      W = 'F3 [' + R + ']'
     C                   ON-ERROR  00100
     C                   EVAL      W = 'F3 E100'
     C                   ON-ERROR
     C                   EVAL      W = 'F3 EOTH'
     C                   ENDMON
     C     W             DSPLY
     C                   MONITOR
     C                   EVAL      R = %SUBST(VAR():1:2)
     C                   EVAL      W = 'V1 [' + R + ']'
     C                   ON-ERROR  00100
     C                   EVAL      W = 'V1 E100'
     C                   ON-ERROR
     C                   EVAL      W = 'V1 EOTH'
     C                   ENDMON
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 20
     C                   SUBST(E)  S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'S1 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'S1 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 9
     C     3             SUBST(E)  S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'S2 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'S2 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 11
     C                   SUBST(E)  S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'S3 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'S3 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 3
     C                   SUBST(E)  S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'S4 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'S4 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 1
     C     2             SUBST(E)  S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'S5 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'S5 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   EVAL      X = '**********'
     C                   EVAL      K = 9
     C     3             SUBST(EP) S:K           X
     C                   IF        %ERROR
     C                   EVAL      W = 'P1 ERR [' + X + ']'
     C                   ELSE
     C                   EVAL      W = 'P1 OK  [' + X + ']'
     C                   ENDIF
     C     W             DSPLY
     C                   SETON                                        LR
     P FIX             B
     D FIX             PI            10
     C                   RETURN    'ab'
     P FIX             E
     P VAR             B
     D VAR             PI            10    VARYING
     C                   RETURN    'ab'
     P VAR             E
