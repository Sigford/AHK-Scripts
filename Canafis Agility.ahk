1::

loop
{
;Random Sleeps
	Random, s1, 150, 250

;Start
	Random, x1, 635, 670
	Random, y1, 610, 623
	Random, s2, 7250, 7800
	
		Mousemove, x1, y1, speed
		sleep s1
		click
		sleep s2
4::
loop 1
{		
;Obstacle 1
	Random, x2, 554, 619
	Random, y2, 532, 595
	Random, s3, 5050, 5350
	
		Mousemove, x2, y2, speed
		sleep s1
		click
		sleep s3
		
;Obstacle 2
	Random, x3, 768, 802
	Random, y3, 735, 752
	Random, s4, 6000, 6300
	
		Mousemove, x3, y3, speed
		sleep s1
		click
		sleep s4
		
;Obstacle 3
	Random, x4, 943, 1013
	Random, y4, 768, 795
	Random, s5, 5500, 6000
	
		Mousemove, x4, y4, speed
		sleep s1
		click
		sleep s5
		
;Obstacle 4
	Random, x5, 1017, 1081
	Random, y5, 570, 597
	Random, s6, 6200, 6500
	
		Mousemove, x5, y5, speed
		sleep s1
		click
		sleep s6
		
;Obstacle 5
	Random, x6, 868, 896
	Random, y6, 497, 516
	Random, s7, 8100, 8300
	
		Mousemove, x6, y6, speed
		sleep s1
		click
		sleep s7
		
;Obstacle 6
	Random, x7, 767, 805
	Random, y7, 218, 236
	Random, s8, 7100, 7400
	
		Mousemove, x7, y7, speed
		sleep s1
		click
		sleep s8
		
;Obstacle 7
	Random, x8, 539, 575
	Random, y8, 540, 568
	Random, s9, 6100, 6350
	
		Mousemove, x8, y8, speed
		sleep s1
		click
		sleep s9
}
}

2::reload
3::exitapp