      * IBMI1088E: %EDITC on binary fields, zero and not zero
      * (jariko issue 1088).
      * Run by Ibmi1088Test.editCodesOfBinaryNumbers.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, B 0 = binary without decimals); C = code. %EDITC writes
      * a number as text, as the edit code in its second argument says.
      * Each case shows its result between [ ] with DSPLY, and has the
      * expected one in its comment.
     D M               S             52
     D V               S             30    VARYING
     D B40             S              4B 0
     D B90             S              9B 0
     C                   EVAL      B40 = 0
      * K401 %EDITC(B40:'1') of 0 [    0]
     C                   EVAL      V = %EDITC(B40:'1')
     C                   EVAL      M = 'K401 [' + V + ']'
     C     M             DSPLY
      * K402 %EDITC(B40:'2') of 0 [     ]
     C                   EVAL      V = %EDITC(B40:'2')
     C                   EVAL      M = 'K402 [' + V + ']'
     C     M             DSPLY
      * K403 %EDITC(B40:'3') of 0 [   0]
     C                   EVAL      V = %EDITC(B40:'3')
     C                   EVAL      M = 'K403 [' + V + ']'
     C     M             DSPLY
      * K404 %EDITC(B40:'4') of 0 [    ]
     C                   EVAL      V = %EDITC(B40:'4')
     C                   EVAL      M = 'K404 [' + V + ']'
     C     M             DSPLY
      * K405 %EDITC(B40:'A') of 0 [    0  ]
     C                   EVAL      V = %EDITC(B40:'A')
     C                   EVAL      M = 'K405 [' + V + ']'
     C     M             DSPLY
      * K406 %EDITC(B40:'B') of 0 [       ]
     C                   EVAL      V = %EDITC(B40:'B')
     C                   EVAL      M = 'K406 [' + V + ']'
     C     M             DSPLY
      * K407 %EDITC(B40:'C') of 0 [   0  ]
     C                   EVAL      V = %EDITC(B40:'C')
     C                   EVAL      M = 'K407 [' + V + ']'
     C     M             DSPLY
      * K408 %EDITC(B40:'D') of 0 [      ]
     C                   EVAL      V = %EDITC(B40:'D')
     C                   EVAL      M = 'K408 [' + V + ']'
     C     M             DSPLY
      * K409 %EDITC(B40:'J') of 0 [    0 ]
     C                   EVAL      V = %EDITC(B40:'J')
     C                   EVAL      M = 'K409 [' + V + ']'
     C     M             DSPLY
      * K410 %EDITC(B40:'K') of 0 [      ]
     C                   EVAL      V = %EDITC(B40:'K')
     C                   EVAL      M = 'K410 [' + V + ']'
     C     M             DSPLY
      * K411 %EDITC(B40:'L') of 0 [   0 ]
     C                   EVAL      V = %EDITC(B40:'L')
     C                   EVAL      M = 'K411 [' + V + ']'
     C     M             DSPLY
      * K412 %EDITC(B40:'M') of 0 [     ]
     C                   EVAL      V = %EDITC(B40:'M')
     C                   EVAL      M = 'K412 [' + V + ']'
     C     M             DSPLY
      * K413 %EDITC(B40:'N') of 0 [     0]
     C                   EVAL      V = %EDITC(B40:'N')
     C                   EVAL      M = 'K413 [' + V + ']'
     C     M             DSPLY
      * K414 %EDITC(B40:'O') of 0 [      ]
     C                   EVAL      V = %EDITC(B40:'O')
     C                   EVAL      M = 'K414 [' + V + ']'
     C     M             DSPLY
      * K415 %EDITC(B40:'P') of 0 [    0]
     C                   EVAL      V = %EDITC(B40:'P')
     C                   EVAL      M = 'K415 [' + V + ']'
     C     M             DSPLY
      * K416 %EDITC(B40:'Q') of 0 [     ]
     C                   EVAL      V = %EDITC(B40:'Q')
     C                   EVAL      M = 'K416 [' + V + ']'
     C     M             DSPLY
      * K417 %EDITC(B40:'Z') of 0 [    ]
     C                   EVAL      V = %EDITC(B40:'Z')
     C                   EVAL      M = 'K417 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      B40 = 5
      * K418 %EDITC(B40:'1') of 5 [    5]
     C                   EVAL      V = %EDITC(B40:'1')
     C                   EVAL      M = 'K418 [' + V + ']'
     C     M             DSPLY
      * K419 %EDITC(B40:'2') of 5 [    5]
     C                   EVAL      V = %EDITC(B40:'2')
     C                   EVAL      M = 'K419 [' + V + ']'
     C     M             DSPLY
      * K420 %EDITC(B40:'3') of 5 [   5]
     C                   EVAL      V = %EDITC(B40:'3')
     C                   EVAL      M = 'K420 [' + V + ']'
     C     M             DSPLY
      * K421 %EDITC(B40:'4') of 5 [   5]
     C                   EVAL      V = %EDITC(B40:'4')
     C                   EVAL      M = 'K421 [' + V + ']'
     C     M             DSPLY
      * K422 %EDITC(B40:'A') of 5 [    5  ]
     C                   EVAL      V = %EDITC(B40:'A')
     C                   EVAL      M = 'K422 [' + V + ']'
     C     M             DSPLY
      * K423 %EDITC(B40:'B') of 5 [    5  ]
     C                   EVAL      V = %EDITC(B40:'B')
     C                   EVAL      M = 'K423 [' + V + ']'
     C     M             DSPLY
      * K424 %EDITC(B40:'C') of 5 [   5  ]
     C                   EVAL      V = %EDITC(B40:'C')
     C                   EVAL      M = 'K424 [' + V + ']'
     C     M             DSPLY
      * K425 %EDITC(B40:'D') of 5 [   5  ]
     C                   EVAL      V = %EDITC(B40:'D')
     C                   EVAL      M = 'K425 [' + V + ']'
     C     M             DSPLY
      * K426 %EDITC(B40:'J') of 5 [    5 ]
     C                   EVAL      V = %EDITC(B40:'J')
     C                   EVAL      M = 'K426 [' + V + ']'
     C     M             DSPLY
      * K427 %EDITC(B40:'K') of 5 [    5 ]
     C                   EVAL      V = %EDITC(B40:'K')
     C                   EVAL      M = 'K427 [' + V + ']'
     C     M             DSPLY
      * K428 %EDITC(B40:'L') of 5 [   5 ]
     C                   EVAL      V = %EDITC(B40:'L')
     C                   EVAL      M = 'K428 [' + V + ']'
     C     M             DSPLY
      * K429 %EDITC(B40:'M') of 5 [   5 ]
     C                   EVAL      V = %EDITC(B40:'M')
     C                   EVAL      M = 'K429 [' + V + ']'
     C     M             DSPLY
      * K430 %EDITC(B40:'N') of 5 [     5]
     C                   EVAL      V = %EDITC(B40:'N')
     C                   EVAL      M = 'K430 [' + V + ']'
     C     M             DSPLY
      * K431 %EDITC(B40:'O') of 5 [     5]
     C                   EVAL      V = %EDITC(B40:'O')
     C                   EVAL      M = 'K431 [' + V + ']'
     C     M             DSPLY
      * K432 %EDITC(B40:'P') of 5 [    5]
     C                   EVAL      V = %EDITC(B40:'P')
     C                   EVAL      M = 'K432 [' + V + ']'
     C     M             DSPLY
      * K433 %EDITC(B40:'Q') of 5 [    5]
     C                   EVAL      V = %EDITC(B40:'Q')
     C                   EVAL      M = 'K433 [' + V + ']'
     C     M             DSPLY
      * K434 %EDITC(B40:'Z') of 5 [   5]
     C                   EVAL      V = %EDITC(B40:'Z')
     C                   EVAL      M = 'K434 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      B40 = -5
      * K435 %EDITC(B40:'1') of -5 [    5]
     C                   EVAL      V = %EDITC(B40:'1')
     C                   EVAL      M = 'K435 [' + V + ']'
     C     M             DSPLY
      * K436 %EDITC(B40:'2') of -5 [    5]
     C                   EVAL      V = %EDITC(B40:'2')
     C                   EVAL      M = 'K436 [' + V + ']'
     C     M             DSPLY
      * K437 %EDITC(B40:'3') of -5 [   5]
     C                   EVAL      V = %EDITC(B40:'3')
     C                   EVAL      M = 'K437 [' + V + ']'
     C     M             DSPLY
      * K438 %EDITC(B40:'4') of -5 [   5]
     C                   EVAL      V = %EDITC(B40:'4')
     C                   EVAL      M = 'K438 [' + V + ']'
     C     M             DSPLY
      * K439 %EDITC(B40:'A') of -5 [    5CR]
     C                   EVAL      V = %EDITC(B40:'A')
     C                   EVAL      M = 'K439 [' + V + ']'
     C     M             DSPLY
      * K440 %EDITC(B40:'B') of -5 [    5CR]
     C                   EVAL      V = %EDITC(B40:'B')
     C                   EVAL      M = 'K440 [' + V + ']'
     C     M             DSPLY
      * K441 %EDITC(B40:'C') of -5 [   5CR]
     C                   EVAL      V = %EDITC(B40:'C')
     C                   EVAL      M = 'K441 [' + V + ']'
     C     M             DSPLY
      * K442 %EDITC(B40:'D') of -5 [   5CR]
     C                   EVAL      V = %EDITC(B40:'D')
     C                   EVAL      M = 'K442 [' + V + ']'
     C     M             DSPLY
      * K443 %EDITC(B40:'J') of -5 [    5-]
     C                   EVAL      V = %EDITC(B40:'J')
     C                   EVAL      M = 'K443 [' + V + ']'
     C     M             DSPLY
      * K444 %EDITC(B40:'K') of -5 [    5-]
     C                   EVAL      V = %EDITC(B40:'K')
     C                   EVAL      M = 'K444 [' + V + ']'
     C     M             DSPLY
      * K445 %EDITC(B40:'L') of -5 [   5-]
     C                   EVAL      V = %EDITC(B40:'L')
     C                   EVAL      M = 'K445 [' + V + ']'
     C     M             DSPLY
      * K446 %EDITC(B40:'M') of -5 [   5-]
     C                   EVAL      V = %EDITC(B40:'M')
     C                   EVAL      M = 'K446 [' + V + ']'
     C     M             DSPLY
      * K447 %EDITC(B40:'N') of -5 [    -5]
     C                   EVAL      V = %EDITC(B40:'N')
     C                   EVAL      M = 'K447 [' + V + ']'
     C     M             DSPLY
      * K448 %EDITC(B40:'O') of -5 [    -5]
     C                   EVAL      V = %EDITC(B40:'O')
     C                   EVAL      M = 'K448 [' + V + ']'
     C     M             DSPLY
      * K449 %EDITC(B40:'P') of -5 [   -5]
     C                   EVAL      V = %EDITC(B40:'P')
     C                   EVAL      M = 'K449 [' + V + ']'
     C     M             DSPLY
      * K450 %EDITC(B40:'Q') of -5 [   -5]
     C                   EVAL      V = %EDITC(B40:'Q')
     C                   EVAL      M = 'K450 [' + V + ']'
     C     M             DSPLY
      * K451 %EDITC(B40:'Z') of -5 [   5]
     C                   EVAL      V = %EDITC(B40:'Z')
     C                   EVAL      M = 'K451 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      B90 = 0
      * K452 %EDITC(B90:'1') of 0 [          0]
     C                   EVAL      V = %EDITC(B90:'1')
     C                   EVAL      M = 'K452 [' + V + ']'
     C     M             DSPLY
      * K453 %EDITC(B90:'2') of 0 [           ]
     C                   EVAL      V = %EDITC(B90:'2')
     C                   EVAL      M = 'K453 [' + V + ']'
     C     M             DSPLY
      * K454 %EDITC(B90:'3') of 0 [        0]
     C                   EVAL      V = %EDITC(B90:'3')
     C                   EVAL      M = 'K454 [' + V + ']'
     C     M             DSPLY
      * K455 %EDITC(B90:'4') of 0 [         ]
     C                   EVAL      V = %EDITC(B90:'4')
     C                   EVAL      M = 'K455 [' + V + ']'
     C     M             DSPLY
      * K456 %EDITC(B90:'A') of 0 [          0  ]
     C                   EVAL      V = %EDITC(B90:'A')
     C                   EVAL      M = 'K456 [' + V + ']'
     C     M             DSPLY
      * K457 %EDITC(B90:'B') of 0 [             ]
     C                   EVAL      V = %EDITC(B90:'B')
     C                   EVAL      M = 'K457 [' + V + ']'
     C     M             DSPLY
      * K458 %EDITC(B90:'C') of 0 [        0  ]
     C                   EVAL      V = %EDITC(B90:'C')
     C                   EVAL      M = 'K458 [' + V + ']'
     C     M             DSPLY
      * K459 %EDITC(B90:'D') of 0 [           ]
     C                   EVAL      V = %EDITC(B90:'D')
     C                   EVAL      M = 'K459 [' + V + ']'
     C     M             DSPLY
      * K460 %EDITC(B90:'J') of 0 [          0 ]
     C                   EVAL      V = %EDITC(B90:'J')
     C                   EVAL      M = 'K460 [' + V + ']'
     C     M             DSPLY
      * K461 %EDITC(B90:'K') of 0 [            ]
     C                   EVAL      V = %EDITC(B90:'K')
     C                   EVAL      M = 'K461 [' + V + ']'
     C     M             DSPLY
      * K462 %EDITC(B90:'L') of 0 [        0 ]
     C                   EVAL      V = %EDITC(B90:'L')
     C                   EVAL      M = 'K462 [' + V + ']'
     C     M             DSPLY
      * K463 %EDITC(B90:'M') of 0 [          ]
     C                   EVAL      V = %EDITC(B90:'M')
     C                   EVAL      M = 'K463 [' + V + ']'
     C     M             DSPLY
      * K464 %EDITC(B90:'N') of 0 [           0]
     C                   EVAL      V = %EDITC(B90:'N')
     C                   EVAL      M = 'K464 [' + V + ']'
     C     M             DSPLY
      * K465 %EDITC(B90:'O') of 0 [            ]
     C                   EVAL      V = %EDITC(B90:'O')
     C                   EVAL      M = 'K465 [' + V + ']'
     C     M             DSPLY
      * K466 %EDITC(B90:'P') of 0 [         0]
     C                   EVAL      V = %EDITC(B90:'P')
     C                   EVAL      M = 'K466 [' + V + ']'
     C     M             DSPLY
      * K467 %EDITC(B90:'Q') of 0 [          ]
     C                   EVAL      V = %EDITC(B90:'Q')
     C                   EVAL      M = 'K467 [' + V + ']'
     C     M             DSPLY
      * K468 %EDITC(B90:'Z') of 0 [         ]
     C                   EVAL      V = %EDITC(B90:'Z')
     C                   EVAL      M = 'K468 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      B90 = -1000
      * K469 %EDITC(B90:'1') of -1000 [      1,000]
     C                   EVAL      V = %EDITC(B90:'1')
     C                   EVAL      M = 'K469 [' + V + ']'
     C     M             DSPLY
      * K470 %EDITC(B90:'2') of -1000 [      1,000]
     C                   EVAL      V = %EDITC(B90:'2')
     C                   EVAL      M = 'K470 [' + V + ']'
     C     M             DSPLY
      * K471 %EDITC(B90:'3') of -1000 [     1000]
     C                   EVAL      V = %EDITC(B90:'3')
     C                   EVAL      M = 'K471 [' + V + ']'
     C     M             DSPLY
      * K472 %EDITC(B90:'4') of -1000 [     1000]
     C                   EVAL      V = %EDITC(B90:'4')
     C                   EVAL      M = 'K472 [' + V + ']'
     C     M             DSPLY
      * K473 %EDITC(B90:'A') of -1000 [      1,000CR]
     C                   EVAL      V = %EDITC(B90:'A')
     C                   EVAL      M = 'K473 [' + V + ']'
     C     M             DSPLY
      * K474 %EDITC(B90:'B') of -1000 [      1,000CR]
     C                   EVAL      V = %EDITC(B90:'B')
     C                   EVAL      M = 'K474 [' + V + ']'
     C     M             DSPLY
      * K475 %EDITC(B90:'C') of -1000 [     1000CR]
     C                   EVAL      V = %EDITC(B90:'C')
     C                   EVAL      M = 'K475 [' + V + ']'
     C     M             DSPLY
      * K476 %EDITC(B90:'D') of -1000 [     1000CR]
     C                   EVAL      V = %EDITC(B90:'D')
     C                   EVAL      M = 'K476 [' + V + ']'
     C     M             DSPLY
      * K477 %EDITC(B90:'J') of -1000 [      1,000-]
     C                   EVAL      V = %EDITC(B90:'J')
     C                   EVAL      M = 'K477 [' + V + ']'
     C     M             DSPLY
      * K478 %EDITC(B90:'K') of -1000 [      1,000-]
     C                   EVAL      V = %EDITC(B90:'K')
     C                   EVAL      M = 'K478 [' + V + ']'
     C     M             DSPLY
      * K479 %EDITC(B90:'L') of -1000 [     1000-]
     C                   EVAL      V = %EDITC(B90:'L')
     C                   EVAL      M = 'K479 [' + V + ']'
     C     M             DSPLY
      * K480 %EDITC(B90:'M') of -1000 [     1000-]
     C                   EVAL      V = %EDITC(B90:'M')
     C                   EVAL      M = 'K480 [' + V + ']'
     C     M             DSPLY
      * K481 %EDITC(B90:'N') of -1000 [      -1,000]
     C                   EVAL      V = %EDITC(B90:'N')
     C                   EVAL      M = 'K481 [' + V + ']'
     C     M             DSPLY
      * K482 %EDITC(B90:'O') of -1000 [      -1,000]
     C                   EVAL      V = %EDITC(B90:'O')
     C                   EVAL      M = 'K482 [' + V + ']'
     C     M             DSPLY
      * K483 %EDITC(B90:'P') of -1000 [     -1000]
     C                   EVAL      V = %EDITC(B90:'P')
     C                   EVAL      M = 'K483 [' + V + ']'
     C     M             DSPLY
      * K484 %EDITC(B90:'Q') of -1000 [     -1000]
     C                   EVAL      V = %EDITC(B90:'Q')
     C                   EVAL      M = 'K484 [' + V + ']'
     C     M             DSPLY
      * K485 %EDITC(B90:'Z') of -1000 [     1000]
     C                   EVAL      V = %EDITC(B90:'Z')
     C                   EVAL      M = 'K485 [' + V + ']'
     C     M             DSPLY
     C                   SETON                                        LR
