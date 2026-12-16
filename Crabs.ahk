1::

loop


{
Winactivate, RuneLite - DaNanny

;Besure to set camera SouthEast


;Spot1
Random, x1, 342, 356
Random, y1, 104, 118

;Spot2
Random, x2, 161, 182
Random, y2, 127, 135

;Spot1 -> Base
Random, x3, 140, 157
Random, y3, 318, 339

;Spot2 -> Base
Random, x4, 411, 426
Random, y4, 284, 301

;Random sleep for resetting combat timer
Random, s1, 600000, 660000

;Random sleep for Runtime to Spot1 (7 seconds
Random, s2, 7500, 8500

;Random Sleep for Runtime to Spot2 (8 seconds)
Random, s3, 8500, 9500

;General Sleep
Random, s4, 250, 600

sleep s1

;Moving to Spot1
Mousemove, 354, 122, 5
sleep s4
click
sleep s2
;Moving Spot1 -> Base
Mousemove, 142, 317, 5
sleep s4
click
sleep s2
sleep s1
;Moving to Spot2
Mousemove, 178, 131, 5
sleep s4
click
sleep s3
;Moving Spot2 -> Base
Mousemove, 408, 301, 3
sleep s4
click
sleep s3
sleep s4




}

2::reload
3::exitapp
4::pause