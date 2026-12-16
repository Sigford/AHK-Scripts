1::

loop

;Rimmington House, Face west


{
Winactivate, RuneLite - DaNanny

X1=159
Y1=129
X2=242
Y2=171

;Bone Unnote

PixelSearch, FoundX, FoundY, %X1%, %Y1%, %X2%, %Y2%, 0x562400, 3, Fast RGB
if (ErrorLevel=0)
{
Mousemove, 672, 465, 5
sleep 200
click
sleep 200
Mousemove, %FoundX%, %FoundY%, 10
sleep 500
click
sleep 4000
Send, {Numpad3}
sleep 250
}

else {
	MsgBox, Color Not Found
}

X7=365
Y7=232
X8=375
Y8=241

;Find House Entrance

PixelSearch, FoundX, FoundY, %X7%, %Y7%, %X8%, %Y8%, 0x1636E8, 0, Fast RGB
if (ErrorLevel=0)
{
 Mousemove, %FoundX%, %FoundY%, 10
 sleep 500
 click
 sleep 4000
}
Mousemove, 370, 238
sleep 200
click
sleep 6000

X3=347
Y3=182
X4=367
Y4=187

;Alter Find

PixelSearch, FoundX, FoundY, %X3%, %Y3%, %X4%, %Y4%, 0x1636E8, 0, Fast RGB
if (ErrorLevel=0)
{
 Mousemove, 630, 465, 8
 sleep 250
 click
 Mousemove, %FoundX%, %FoundY%, 10
 sleep 500
 click
 sleep 4500
}

else {
	MsgBox, Color Not Found
}

loop 24

{

Mousemove, 630, 465, 5
sleep 200
click
Mousemove, 279, 185, 3
sleep 275
click
sleep 150
}
sleep 400

X5=139
Y5=172
X6=190
Y6=235

;Portal Find

PixelSearch, FoundX, FoundY, %X5%, %Y5%, %X6%, %Y6%, 0x1636E8, 0, Fast RGB
if (ErrorLevel=0)
{
 Mousemove, %FoundX%, %FoundY%, 10
 sleep 500
 click
 sleep 6000
}

else {
	MsgBox, Color Not Found
}

}

2::reload
3::exitapp
