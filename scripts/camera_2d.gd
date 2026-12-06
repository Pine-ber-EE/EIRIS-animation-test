extends Camera2D

var mx
var my
var start = false
var follow = false
var sy = -15800
var scroll = false


func _process(delta: float) -> void:
	print(start)
	print(position.x)
	print(position.y)
	if start:
		follow = true
	mx = get_global_mouse_position().x
	my = get_global_mouse_position().y
	if start:
		position.x = 25*dist_calc(mx)
		position.y = 25*dist_calc(my)
	elif scroll:
		sy = sy-100*dist_calc(position.y)
		position.y=sy
	else:
		position.y = -15800
	
func dist_calc(num: float):
	return 2/(1+exp(-0.01*num))-1	
