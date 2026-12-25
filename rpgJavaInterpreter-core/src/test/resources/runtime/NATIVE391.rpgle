      * NATIVE391: MOVEA in a procedure of an array of its own (a local
      * array, an array parameter) into a data structure of the program,
      * as in DTAREAPROC. Run by NativeRuntimeTest.moveaOwnArrays, which
      * expects the same output on both runtimes (the old runtime's) and
      * no statement handed to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, its length on its line, its fields below it
      * by from-to positions; a length alone = a string; VARYING = of
      * variable length; DIM(n) = an array of n elements); C = code. P ...
      * B and P ... E = start and end of a procedure (PR = its prototype,
      * PI = its interface, a parameter line below them: an array passed
      * by reference). EVAL = assignment; CALLP = call of a procedure;
      * MOVEA = the elements of the array, one after the other, written
      * over the first characters of the data structure (cut to its
      * length, the rest of it kept; S1, S2, D3A and D3B show their
      * characters); 'A' + B = text A followed by B; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DDS1              DS            10
     D  S1                     1     10
     DDS2              DS             6
     D  S2                     1      6
     DDS3              DS            14
     D  D3A                    1      4
     D  D3B                    5     14
     DR                S             40    VARYING
     DGA               S              3    DIM(2)
     DPM               PR
     DPA               PR
     DpA                              3    DIM(2)
      * PM moves its array L5 ('Foo  ' and 'Bar  ') into DS1 (as long as
      * L5), DS2 (shorter: cut) and DS3 (longer: its last 4 characters
      * kept).
      * Expected: Foo  Bar  |Foo  B|Foo  Bar  zzzz|Foo |
     C                   CALLP     PM()
     C                   EVAL      R = S1 + '|' + S2 + '|' + D3A + D3B
     C                   EVAL      R = R + '|' + D3A + '|'
     C     R             DSPLY
      * PA moves its array parameter, GA ('gg1' and 'gg2'), into DS3.
      * Expected: gg1gg2ar  zzzz|g2ar  zzzz (D3B: positions 5 to 14)
     C                   EVAL      GA(1) = 'gg1'
     C                   EVAL      GA(2) = 'gg2'
     C                   CALLP     PA(GA)
     C                   EVAL      R = D3A + D3B + '|' + D3B
     C     R             DSPLY
     C                   SETON                                        LR
      * PM: DS3 all 'z' first, then the three MOVEA of L5
     PPM               B
     DPM               PI
     DL5               S              5    DIM(2)
     C                   EVAL      DS3 = 'zzzzzzzzzzzzzz'
     C                   EVAL      L5(1) = 'Foo'
     C                   EVAL      L5(2) = 'Bar'
     C                   MOVEA     L5            DS1
     C                   MOVEA     L5            DS2
     C                   MOVEA     L5            DS3
     PPM               E
      * PA: MOVEA of its array parameter into DS3
     PPA               B
     DPA               PI
     DpA                              3    DIM(2)
     C                   MOVEA     pA            DS3
     PPA               E
