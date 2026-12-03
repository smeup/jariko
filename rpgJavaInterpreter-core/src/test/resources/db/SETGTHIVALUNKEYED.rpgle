      * Regression: *HIVAL as factor 1 of SETGT on an UNKEYED (arrival sequence) file.
      * The search argument of an unkeyed file is a Relative Record Number, and *HIVAL stands for
      * "after the last record": SETGT *HIVAL then READP returns the last record, SETGT *HIVAL then
      * READ hits end of file. Behaviour proven on IBM i with docs/ibmi-proof/RPGPROOF14 (T1, T2, T6).
      * jariko used to fail with TODO("'HiValValue.asString' is not yet implemented").
     FHvUnkeyed if   e             disk
      * Record format of the file:
      *  R HVFMT
      *    KEYTST         5          COLHDG('KEY')
      *    DESTST        40          COLHDG('DESCRIPTION')
      ***************************************************
     D result          S             52    inz(*blanks)
      *
      * SETGT *HIVAL, READP: the last record, if there is one
     C     *hival        setgt     HvUnkeyed
     C                   readp     HvUnkeyed
     C                   if        %eof(HvUnkeyed)
     C                   eval      result = 'Last: none'
     C                   else
     C                   eval      result = 'Last: ' + DESTST
     C                   endif
     C                   dsply                   result
      * SETGT *HIVAL, READ: nothing after the end
     C     *hival        setgt     HvUnkeyed
     C                   read      HvUnkeyed
     C                   if        %eof(HvUnkeyed)
     C                   eval      result = 'Next: EOF'
     C                   else
     C                   eval      result = 'Next: ' + DESTST
     C                   endif
     C                   dsply                   result
      * Closing resources.
     C                   seton                                        lr
