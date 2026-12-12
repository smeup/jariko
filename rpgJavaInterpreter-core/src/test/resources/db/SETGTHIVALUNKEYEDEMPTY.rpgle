      * Regression (empty table variant of SETGTHIVALUNKEYED): *HIVAL as factor 1 of SETGT on an UNKEYED file.
      * The search argument of an unkeyed file is a Relative Record Number, and *HIVAL stands for
      * "after the last record": SETGT *HIVAL then READP returns the last record, SETGT *HIVAL then
      * READ hits end of file. Behaviour proven on IBM i with docs/ibmi-proof/RPGPROOF14 (T1, T2, T6).
      * jariko used to fail with TODO("'HiValValue.asString' is not yet implemented").
     FHvEmpty   if   e             disk
      * Record format of the file:
      *  R HVFMTE
      *    KEYTST         5          COLHDG('KEY')
      *    DESTST        40          COLHDG('DESCRIPTION')
      ***************************************************
     D result          S             52    inz(*blanks)
      *
      * SETGT *HIVAL, READP: the last record, if there is one
     C     *hival        setgt     HvEmpty
     C                   readp     HvEmpty
     C                   if        %eof(HvEmpty)
     C                   eval      result = 'Last: none'
     C                   else
     C                   eval      result = 'Last: ' + DESTST
     C                   endif
     C                   dsply                   result
      * SETGT *HIVAL, READ: nothing after the end
     C     *hival        setgt     HvEmpty
     C                   read      HvEmpty
     C                   if        %eof(HvEmpty)
     C                   eval      result = 'Next: EOF'
     C                   else
     C                   eval      result = 'Next: ' + DESTST
     C                   endif
     C                   dsply                   result
      * Closing resources.
     C                   seton                                        lr
