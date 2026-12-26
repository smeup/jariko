      * NATC490: a program that calls itself (IBM i refuses that), run by
      * NATIVE490. In jariko the two calls share the variables, and the inner
      * one, which ends with LR, clears them: when the outer one goes on, a
      * variable has a value only once it is assigned again (MODE and LEV are,
      * as the CALL gives them back). Reading another one ends the program
      * with an error on the statement that reads it. MODE chooses the case,
      * a subroutine each, whose comment says what happens after the call;
      * "fails at X" is the statement the error names.
      * RPG notes: see NATIVE473. CASEQ = calls the subroutine (result field)
      * when factor 1 is equal to factor 2; LEAVESR = ends the subroutine;
      * LEAVE and ITER = end the loop, or its pass; MONITOR / ON-ERROR = try /
      * catch. No GOTO here: see NATC491.
     D MODE            S              3  0
     D LEV             S              3  0
     D G               S              7  0 INZ(1)
     D I               S              3  0
     D E               S              3  0 INZ(2)
     D Q               S              5  2
     D S               S             10    INZ('START')
     D V               S             10    VARYING
     D DS              DS
     D  F1                           10    INZ('FIELD')
     D  F2                            7  0 INZ(6)
     D ARR             S              3  0 DIM(3) INZ(4)
     D Z               S              3  0
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   PARM                    LEV
      * The inner call only shows that it runs, then ends
     C                   EVAL      LEV = LEV + 1
     C                   IF        LEV > 1
     C                   EVAL      G = G + 1
     C     G             DSPLY
      * Cases 23, 24 and 25: the inner call calls again, or fails
     C                   IF        MODE = 23 AND LEV = 2
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'LEVEL 2'     DSPLY
     C                   ENDIF
     C                   IF        (MODE = 24 OR MODE = 25) AND LEV = 2
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      G = G + 1
     C                   ENDIF
     C                   SETON                                        LR
     C                   RETURN
     C                   ENDIF
     C     MODE          CASEQ     1             SR01
     C     MODE          CASEQ     2             SR02
     C     MODE          CASEQ     3             SR03
     C     MODE          CASEQ     4             SR04
     C     MODE          CASEQ     5             SR05
     C     MODE          CASEQ     6             SR06
     C     MODE          CASEQ     7             SR07
     C     MODE          CASEQ     8             SR08
     C     MODE          CASEQ     9             SR09
     C     MODE          CASEQ     10            SR10
     C     MODE          CASEQ     11            SR11
     C     MODE          CASEQ     12            SR12
     C     MODE          CASEQ     13            SR13
     C     MODE          CASEQ     14            SR14
     C     MODE          CASEQ     15            SR15
     C     MODE          CASEQ     16            SR16
     C     MODE          CASEQ     17            SR17
     C     MODE          CASEQ     18            SR18
     C     MODE          CASEQ     19            SR19
     C     MODE          CASEQ     20            SR20
     C     MODE          CASEQ     21            SR21
     C     MODE          CASEQ     22            SR22
     C     MODE          CASEQ     23            SR23
     C     MODE          CASEQ     24            SR24
     C     MODE          CASEQ     25            SR25
     C     MODE          CASEQ     26            SR26
     C     MODE          CASEQ     27            SR27
     C     MODE          CASEQ     28            SR28
     C     MODE          CASEQ     29            SR29
     C     MODE          CASEQ     30            SR30
     C     MODE          CASEQ     31            SR31
     C     MODE          CASEQ     32            SR32
     C                   ENDCS
     C     'END'         DSPLY
     C                   SETON                                        LR
      * 1. nothing is read: the program ends well
     C     SR01          BEGSR
     C  N50              CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'GOES ON'     DSPLY
     C                   ENDSR
      * 2. a number read by a later statement: fails at the EVAL
     C     SR02          BEGSR
     C                   EVAL      I = E
     C                   EVAL      Z = E
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'GOES ON'     DSPLY
     C                   EVAL      G = G + 1
     C     'NOT HERE'    DSPLY
     C                   ENDSR
      * 3. variables assigned, then read: right; then V, never
      *    assigned: fails at the last DSPLY
     C     SR03          BEGSR
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      G = 7
     C                   EVAL      S = 'NEW'
     C     G             DSPLY
     C     S             DSPLY
     C                   EVAL      G = G * 2
     C     G             DSPLY
     C     V             DSPLY
     C                   ENDSR
      * 4. in an IF: the rest of its body, then what follows; fails at
      *    the second IF
     C     SR04          BEGSR
     C                   IF        G = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   IF        LEV = 2
     C     'IN IF'       DSPLY
     C                   ENDIF
     C                   ELSE
     C     'NOT HERE'    DSPLY
     C                   ENDIF
     C     'AFTER IF'    DSPLY
     C                   IF        S = 'START'
     C     'NOT HERE'    DSPLY
     C                   ENDIF
     C                   ENDSR
      * 5. in a DO without an index: its three passes
     C     SR05          BEGSR
     C                   DO        3
     C     'PASS'        DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ENDIF
     C                   ENDDO
     C     'AFTER DO'    DSPLY
     C                   ENDSR
      * 6. in a DO with an index, read to go on: fails at the DO
     C     SR06          BEGSR
     C     1             DO        3             I
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ENDIF
     C     'PASS'        DSPLY
     C                   ENDDO
     C                   ENDSR
      * 7. the same, the index assigned again: 1, 3, 4, then 5
     C     SR07          BEGSR
     C     1             DO        4             I
     C     I             DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      I = 2
     C                   ENDIF
     C                   ENDDO
     C     I             DSPLY
     C                   ENDSR
      * 8. in a FOR, the index assigned again, then ITER: 9, 4, 2
      *    then 0
     C     SR08          BEGSR
     C                   FOR       I = 9 BY 2 DOWNTO 1
     C     I             DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      I = 6
     C                   ITER
     C                   ENDIF
     C     'END OF PASS' DSPLY
     C                   ENDFOR
     C     I             DSPLY
     C                   ENDSR
      * 9. in a FOR whose end is a variable: fails at the FOR
     C     SR09          BEGSR
     C                   FOR       I = 1 TO E
     C     I             DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      I = 1
     C                   ENDIF
     C                   ENDFOR
     C                   ENDSR
      * 10. in a DOW, then ITER: 1, 2, 3, 4, then 7
     C     SR10          BEGSR
     C                   DOW       LEV < 5
     C     LEV           DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ITER
     C                   ENDIF
     C                   EVAL      LEV = LEV + 1
     C                   ENDDO
     C                   DOU       LEV = 7
     C                   EVAL      LEV = LEV + 1
     C                   ENDDO
     C     LEV           DSPLY
     C                   ENDSR
      * 11. in a DOW whose condition is a variable: fails at the DOW
     C     SR11          BEGSR
     C                   DOW       G < 5
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ENDDO
     C                   ENDSR
      * 12. in a DOU: 1, 2, 3 then 4
     C     SR12          BEGSR
     C                   DOU       LEV > 3
     C     LEV           DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ELSE
     C                   EVAL      LEV = LEV + 1
     C                   ENDIF
     C                   ENDDO
     C     LEV           DSPLY
     C                   ENDSR
      * 13. in a DOU, then LEAVE: the condition is not read
     C     SR13          BEGSR
     C                   DOU       G = 5
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   IF        LEV = 2
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C     'LEFT'        DSPLY
     C                   ENDSR
      * 14. in a DOWLT, 1 to 3; then a DOUGT, 1 to 3; fails at the last
      *    DOWLT
     C     SR14          BEGSR
     C     LEV           DOWLT     4
     C     LEV           DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ITER
     C                   ENDIF
     C                   EVAL      LEV = LEV + 1
     C                   ENDDO
     C                   EVAL      LEV = 1
     C     LEV           DOUGT     3
     C     LEV           DSPLY
     C                   EVAL      LEV = LEV + 1
     C                   ENDDO
     C     G             DOWLT     4
     C                   ENDDO
     C                   ENDSR
      * 15. in a DOUGT, 1 to 3; then a field of a data structure: fails
      *    at the DSPLY
     C     SR15          BEGSR
     C     LEV           DOUGT     3
     C     LEV           DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ITER
     C                   ENDIF
     C                   EVAL      LEV = LEV + 1
     C                   ENDDO
     C     F2            DSPLY
     C                   ENDSR
      * 16. in a subroutine that ends with LEAVESR, called again after
      *    it: fails at the last EVAL
     C     SR16          BEGSR
     C                   EXSR      SUBR
     C     'AFTER SUBR'  DSPLY
     C                   EXSR      SUBR
     C     'AFTER SUBR'  DSPLY
     C                   EVAL      S = S + '.'
     C                   ENDSR
      * 17. the same subroutine in a loop: three passes
     C     SR17          BEGSR
     C                   DO        3
     C                   EXSR      SUBR
     C     'PASS'        DSPLY
     C                   ENDDO
     C                   ENDSR
      * 18. in a MONITOR, then a division by zero it handles; fails at
      *    the EVAL of its ON-ERROR
     C     SR18          BEGSR
     C                   MONITOR
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      Z = 0
     C                   EVAL      Z = 5 / Z
     C     'NOT HERE'    DSPLY
     C                   ON-ERROR  00102
     C     'CAUGHT'      DSPLY
     C     LEV           DSPLY
     C                   EVAL      G = G + 1
     C                   ENDMON
     C                   ENDSR
      * 19. in a SELECT; an element of an array: fails at the DSPLY
     C     SR19          BEGSR
     C                   SELECT
     C                   WHEN      G = 0
     C     'NOT HERE'    DSPLY
     C                   WHEN      G = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'IN WHEN'     DSPLY
     C                   OTHER
     C     'NOT HERE'    DSPLY
     C                   ENDSL
     C     'AFTER SEL'   DSPLY
     C     ARR(1)        DSPLY
     C                   ENDSR
      * 20. in two loops, then LEAVE of the inner one: INNER, OUTER,
      *    INNER twice, OUTER
     C     SR20          BEGSR
     C                   DO        2
     C                   DO        2
     C     'INNER'       DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C     'OUTER'       DSPLY
     C                   ENDDO
     C                   ENDSR
      * 21. in a subroutine that ends with a LEAVE, or with an ITER, of the
      *    loop that calls it: PASS, PASS, LEFT
     C     SR21          BEGSR
     C                   DO        5
     C     'PASS'        DSPLY
     C                   EXSR      SUBL
     C     'NOT HERE'    DSPLY
     C                   ENDDO
     C     'LEFT'        DSPLY
     C                   ENDSR
      * 22. a CALL with an error indicator: fails at the last EVAL
     C     SR22          BEGSR
     C                   CALL      'NATC490'                            99
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      LEV = LEV + 1
     C     LEV           DSPLY
     C                   EVAL      I = LEV + E
     C                   ENDSR
      * 23. three calls: the second goes on after the third, then the
      *    first; fails at the EVAL
     C     SR23          BEGSR
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'LEVEL 1'     DSPLY
     C                   EVAL      I = E
     C                   ENDSR
      * 24. three calls, the second fails as it reads G; the first, with
      *    an error indicator, goes on: fails at the EVAL
     C     SR24          BEGSR
     C                   CALL      'NATC490'                            99
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     'GOES ON'     DSPLY
     C                   IF        *IN99
     C     'FAILED'      DSPLY
     C                   ENDIF
     C                   EVAL      I = E
     C                   ENDSR
      * 25. the same in a MONITOR, which does not handle such an error:
      *    fails at the EVAL of the second call
     C     SR25          BEGSR
     C                   MONITOR
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ON-ERROR
     C     'CAUGHT'      DSPLY
     C                   ENDMON
     C                   ENDSR
      * 26. in a FOR with an index that has decimals: 1.00, 3.25, then 4.25
     C     SR26          BEGSR
     C                   FOR       Q = 1 TO 4
     C     Q             DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      Q = 2.25
     C                   ENDIF
     C                   ENDFOR
     C     Q             DSPLY
     C                   ENDSR
      * 27. in a DO with such an index, compared without its decimals:
      *    1.00, 3.25, 4.25, then 5.25
     C     SR27          BEGSR
     C     1             DO        4             Q
     C     Q             DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      Q = 2.25
     C                   ENDIF
     C                   ENDDO
     C     Q             DSPLY
     C                   ENDSR
      * 28. a varying string assigned, then an element: fails at the EVAL
     C     SR28          BEGSR
     C                   EVAL      ARR(1) = 3
     C                   EVAL      V = 'VAR'
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   EVAL      V = 'AGAIN'
     C     V             DSPLY
     C                   EVAL      ARR(1) = 3
     C                   ENDSR
      * 29. RETURN: the program ends there, without END
     C     SR29          BEGSR
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   IF        LEV = 2
     C                   RETURN
     C                   ENDIF
     C                   ENDSR
      * 30. the ITER of SUBL without a loop around: the program fails
     C     SR30          BEGSR
     C                   EXSR      SUBL
     C     'NOT HERE'    DSPLY
     C                   ENDSR
      * 31. the same with the LEAVE, without the call
     C     SR31          BEGSR
     C                   EVAL      LEV = 2
     C                   EXSR      SUBL
     C     'NOT HERE'    DSPLY
     C                   ENDSR
      * 32. called again by NATJ490, a Java program which then fails with
      *    an error the MONITOR handles: CAUGHT, fails at the EVAL
     C     SR32          BEGSR
     C                   MONITOR
     C                   CALL      'NATJ490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ON-ERROR
     C     'CAUGHT'      DSPLY
     C                   EVAL      I = E
     C                   ENDMON
     C                   ENDSR
      * SUBL: the call and an ITER, when LEV is 1, else a LEAVE
     C     SUBL          BEGSR
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   ITER
     C                   ENDIF
     C                   LEAVE
     C                   ENDSR
      * SUBR: the call, when LEV is 1, then LEAVESR
     C     SUBR          BEGSR
     C     'SUBR'        DSPLY
     C                   IF        LEV = 1
     C                   CALL      'NATC490'
     C                   PARM                    MODE
     C                   PARM                    LEV
     C                   LEAVESR
     C                   ENDIF
     C     'SUBR AGAIN'  DSPLY
     C                   ENDSR
