      * Regression: *HIVAL as factor 1 of SETLL on an UNKEYED (arrival sequence) file.
      * The search argument of an unkeyed file is an RRN: SETLL *HIVAL then READP returns the
      * last record. Behaviour proven on IBM i with docs/ibmi-proof/RPGPROOF14 (T3).
     FHvSetll   if   e             disk
      * Record format of the file:
      *  R HVFMT
      *    KEYTST         5          COLHDG('KEY')
      *    DESTST        40          COLHDG('DESCRIPTION')
      ***************************************************
     D result          S             52    inz(*blanks)
      *
     C     *hival        setll     HvSetll
     C                   readp     HvSetll
     C                   if        %eof(HvSetll)
     C                   eval      result = 'Last: none'
     C                   else
     C                   eval      result = 'Last: ' + DESTST
     C                   endif
     C                   dsply                   result
      * Closing resources.
     C                   seton                                        lr
