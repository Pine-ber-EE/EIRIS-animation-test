extends Camera2D

var mousex
var mousey

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mousex = get_global_mouse_position().x
	mousey = get_global_mouse_position().y
	print(mousex)
	print(mousey)
	position.x = 25*dist_calc(mousex)
	position.y = 25*dist_calc(mousey)
	
func dist_calc(num: float):
	#print(num)
	#print( 2/(1+exp(-abs(0.01*num)))-1 )
	return 2/(1+exp(-0.01*num))-1	
