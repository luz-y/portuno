extends Timer
## A singleton made specifically for Retractable Spike and Spike Cannon 
## to solve desyncronization issue. Emits signal every 100 miliseconds. Which
## means 10 ticks per second.


func _init() -> void:
	autostart = true
	wait_time = 0.1
