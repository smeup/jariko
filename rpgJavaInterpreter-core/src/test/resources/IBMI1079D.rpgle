     D OUT             S             50
     D FU              S             10
     D ME              S             10
     C                   IF        %PARMS>0
     C                   EVAL      OUT='['+%TRIM($FU)+'/'+%TRIM($ME)+']'
     C                   EVAL      $FU='BACK'
     C                   ENDIF
     C                   SETON                                        LR
     C     *INZSR        BEGSR
     C     *ENTRY        PLIST
     C                   PARM                    $FU
     C                   PARM                    $ME
     C                   PARM                    OUT
     C     *LIKE         DEFINE    FU            $FU
     C     *LIKE         DEFINE    ME            $ME
     C                   ENDSR
