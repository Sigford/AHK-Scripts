;0x370056 - Crab
;0x170101 - Burrow
;0x00C800 - Crab Health

1::

loop

{
Winactivate, RuneLite - DaNanny



X1=26
X2=506
Y1=29
Y2=321

CX1=169
CX2=369
CY1=53
CY2=99

Random, s1, 601000, 605000


PixelSearch, FoundX, FoundY, %X1%, %Y1%, %X2%, %Y2%, 0x370056, 0, Fast RGB
if (ErrorLevel=0)
{
Mousemove, %FoundX%, %FoundY%, 10
sleep 500
click
sleep s1
}


PixelSearch, FoundX, FoundY, %X1%, %Y1%, %X2%, %Y2%, 0x000002, 0, Fast RGB
if (ErrorLevel=0)
{
Mousemove, %FoundX%, %FoundY%, 10
sleep 500
click
sleep 8000
}

;PixelSearch, FoundX, FoundY, %CX1%, %CY1%, %CX2%, %CY2%, 0x00C800, 0, Fast RGB
;if (ErrorLevel=0)
;{
;Mousemove, %FoundX%, %FoundY%, 10
;sleep 500
;click
;sleep s1
;}




}









2::reload
3::exitapp