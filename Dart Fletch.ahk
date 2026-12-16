1::

loop

{

Random, x1, 584, 599
Random, y1, 243, 260
Random, x2, 625, 638
Random, y2, 243, 260
Random, s1, 50, 150

Mousemove, x1, y1, 3
click
sleep s1
Mousemove, x2, y2, 3
click
sleep s1
click
sleep s1

}

2::reload
3::exitapp
