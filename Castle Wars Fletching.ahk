1::

loop

;Fletching @Castle Wars
{

;Opening Bank

Random, x1, 245, 289
Random, y1, 106, 131
Random, s1, 300, 450
Random, dx1, 438, 455
Random, dy2, 331, 349

Mousemove, x1, y1, 5
sleep s1
click
sleep s1

Mousemove, dx1, dy2, 5
sleep s3
click
sleep s1

;Get Bowstrings

Random, x2, 86, 94
Random, y2, 116, 127
Random, s2, 325, 475

Mousemove, x2, y2, 5
sleep s2
click
sleep s2

;Get UnstrungBows

Random, x3, 142, 150
Random, y3, 129, 132
Random, s3, 500, 625

Mousemove, x3, y3, 5
sleep s3
click
sleep s3
Send, {Esc}

;Make Bows

Random, x4, 620, 628
Random, y4, 358, 368
Random, x5, 660, 667
Random, y5, 354, 364
Random, s4, 18500, 22500

Mousemove, x4, y4, 5
sleep s2
click
sleep s1
Mousemove, x5, y5, 5
sleep s3
click
sleep 1250
Send, {Space}
sleep s4

}

2::reload
3::exitapp



