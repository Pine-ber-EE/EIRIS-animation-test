extends Camera2D

var mx
var my
var start = false
var follow = false
var sy = -15800
var scroll = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if start:
		follow = true
	#print(position.y)
	#print(start)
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
	#print(num)
	#print( 2/(1+exp(-abs(0.01*num)))-1 )
	return 2/(1+exp(-0.01*num))-1	
