1::

loop
{
;Zoom All the way in
Random, bx1, 582, 595
Random, by1, 245, 255

Random, s1, 375, 400
Random, s2, 2500, 3000

X1=334
Y1=65
X2=498
Y2=236

loop 1

{

PixelSearch, FoundX, FoundY, %X1%, %Y1%, %X2%, %Y2%, 0x1636E8, 0, Fast RGB
if (ErrorLevel=0)
{
Mousemove, %FoundX%, %FoundY%, 3
sleep 200
click
}

else
	{
	MsgBox, Color not found
	Break
	}

sleep 100
}

;Drop

Mousemove, bx1, by1, 5
sleep s1
Send {Shift Down}
sleep s1
click
sleep s1
Send {Shift up}
sleep s1

;Respawn
sleep s2

}

2::reload
3::exitapp
