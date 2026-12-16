1::

loop

{
Winactivate, RuneLite - DaNanny

Random, LoopCount, 12, 16

loop, %LoopCount%

{

Random, x1, 711, 720
Random, y1, 392, 401

Random, s1, 2500, 4000
Random, s2, 500, 800

Mousemove, x1, y1, 3
click
sleep s2
click
sleep s1

}

Random, x2, 239, 298
Random, y2, 165, 252

Mousemove, x2, y2, 5
sleep s2
click
sleep s2


}
2::reload
3::exitapp
