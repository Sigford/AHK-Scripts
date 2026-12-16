1::

MouseGetPos, MouseX, MouseY
PixelGetColor, color, %MouseX%, %MouseY%, RGB
MsgBox The Color at the current cursor position is %color%

2::Reload
3::Exitapp
