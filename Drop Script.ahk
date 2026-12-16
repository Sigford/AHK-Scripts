1::

loop 1

{
Winactivate, RuneLite - DaNanny

Random, s1, 25, 50
Random, s2, 25, 50

;Column 1

;Slot1
Random, c1sx1, 584, 594
Random, c1sy1, 249, 259
;Slot2
Random, c1sx2, 584, 594
Random, c1sy2, 282, 292
;Slot3
Random, c1sx3, 584, 594
Random, c1sy3, 322, 332
;Slot4
Random, c1sx4, 584, 594
Random, c1sy4, 359, 369
;Slot5
Random, c1sx5, 584, 594
Random, c1sy5, 393, 403
;Slot6
Random, c1sx6, 584, 594
Random, c1sy6, 430, 440
;Slot7
Random, c1sx7, 584, 594
Random, c1sy7, 468, 478

;Column 2

;Slot1
Random, c2sx1, 626, 636
Random, c2sy1, 249, 259
;Slot2
Random, c2sx2, 626, 636
Random, c2sy2, 282, 292
;Slot3
Random, c2sx3, 626, 636
Random, c2sy3, 322, 332
;Slot4
Random, c2sx4, 626, 636
Random, c2sy4, 359, 369
;Slot5
Random, c2sx5, 626, 636
Random, c2sy5, 393, 403
;Slot6
Random, c2sx6, 626, 636
Random, c2sy6, 430, 440
;Slot7
Random, c2sx7, 626, 636
Random, c2sy7, 468, 478

;Column 3

;Slot1
Random, c3sx1, 667, 677
Random, c3sy1, 249, 259
;Slot2
Random, c3sx2, 667, 677
Random, c3sy2, 282, 292
;Slot3
Random, c3sx3, 667, 677
Random, c3sy3, 322, 332
;Slot4
Random, c3sx4, 667, 677
Random, c3sy4, 359, 369
;Slot5
Random, c3sx5, 667, 677
Random, c3sy5, 393, 403
;Slot6
Random, c3sx6, 667, 677
Random, c3sy6, 430, 440
;Slot7
Random, c3sx7, 667, 677
Random, c3sy7, 468, 478

;Column 4

;Slot1
Random, c4sx1, 707, 717
Random, c4sy1, 249, 259
;Slot2
Random, c4sx2, 707, 717
Random, c4sy2, 282, 292
;Slot3
Random, c4sx3, 707, 717
Random, c4sy3, 322, 332
;Slot4
Random, c4sx4, 707, 717
Random, c4sy4, 359, 369
;Slot5
Random, c4sx5, 707, 717
Random, c4sy5, 393, 403
;Slot6
Random, c4sx6, 707, 717
Random, c4sy6, 430, 440
;Slot7
Random, c4sx7, 707, 717
Random, c4sy7, 468, 478

Send, {Shift Down}

sleep 250

;Slot 1 Column 1&2
Mousemove, c1sx1, c1sy1, 5
sleep s1
click
sleep s2
Mousemove, c2sx1, c2sy1, 5
sleep s1
click
sleep s2
;Slot 2 Column 1&2
Mousemove, c1sx2, c1sy2, 5
sleep s1
click
sleep s2
Mousemove, c2sx2, c2sy2, 5
sleep s1
click
sleep s2
;Slot 3 Column 1&2
Mousemove, c1sx3, c1sy3, 5
sleep s1
click
sleep s2
Mousemove, c2sx3, c2sy3, 5
sleep s1
click
sleep s2
;Slot 4 Column 1&2
Mousemove, c1sx4, c1sy4, 5
sleep s1
click
sleep s2
Mousemove, c2sx4, c2sy4, 5
sleep s1
click
sleep s2
;Slot 5 Column 1&2
Mousemove, c1sx5, c1sy5, 5
sleep s1
click
sleep s2
Mousemove, c2sx5, c2sy5, 5
sleep s1
click
sleep s2
;Slot 6 Column 1&2
Mousemove, c1sx6, c1sy6, 5
sleep s1
click
sleep s2
Mousemove, c2sx6, c2sy6, 5
sleep s1
click
sleep s2
;Slot 7 Column 1&2
Mousemove, c1sx7, c1sy7, 5
sleep s1
click
sleep s2
Mousemove, c2sx7, c2sy7, 5
sleep s1
click
sleep s2
;Slot 1 Column 3&4
Mousemove, c3sx1, c3sy1, 5
sleep s1
click
sleep s2
Mousemove, c4sx1, c4sy1, 5
sleep s1
click
sleep s2
;Slot 2 Column 3&4
Mousemove, c3sx2, c3sy2, 5
sleep s1
click
sleep s2
Mousemove, c4sx2, c4sy2, 5
sleep s1
click
sleep s2
;Slot 3 Column 3&4
Mousemove, c3sx3, c3sy3, 5
sleep s1
click
sleep s2
Mousemove, c4sx3, c4sy3, 5
sleep s1
click
sleep s2
;Slot 4 Column 3&4
Mousemove, c3sx4, c3sy4, 5
sleep s1
click
sleep s2
Mousemove, c4sx4, c4sy4, 5
sleep s1
click
sleep s2
;Slot 5 Column 3&4
Mousemove, c3sx5, c3sy5, 5
sleep s1
click
sleep s2
Mousemove, c4sx5, c4sy5, 5
sleep s1
click
sleep s2
;Slot 6 Column 3&4
Mousemove, c3sx6, c3sy6, 5
sleep s1
click
sleep s2
Mousemove, c4sx6, c4sy6, 5
sleep s1
click
sleep s2
;Slot 7 Column 3&4
Mousemove, c3sx7, c3sy7, 5
sleep s1
click
sleep s2
Mousemove, c4sx7, c4sy7, 5
sleep s1
click
sleep s2

sleep 500

Send, {Shift Up}



}

2::reload
3::exitapp