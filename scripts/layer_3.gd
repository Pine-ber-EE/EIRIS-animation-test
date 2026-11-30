extends Parallax2D

var bpm = 75.0
var time = 60.0/bpm
var timer = 0
var mod
var bounce
var dist
var bouncen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer = timer + delta
	mod=fmod(timer,time)
	bounce = 2
	
	dist = sqrt(pow($mush1.position.y-get_global_mouse_position().y, 2)+pow($mush1.position.x-get_global_mouse_position().x, 2))
	bouncen = bounce + 3*dist_calc(dist)
	$mush1.scale.y=1+mod/bouncen
	$mush1.scale.x=1+mod/-bouncen
	dist = sqrt(pow($mush2.position.y-get_global_mouse_position().y, 2)+pow($mush2.position.x-get_global_mouse_position().x, 2))	
	bouncen = bounce + 3*dist_calc(dist)
	$mush2.scale.y=1+mod/bouncen
	$mush2.scale.x=1+mod/-bouncen
	dist = sqrt(pow($mush3.position.y-get_global_mouse_position().y, 2)+pow($mush3.position.x-get_global_mouse_position().x, 2))	
	bouncen = bounce + 3*dist_calc(dist)
	$mush3.scale.y=1+mod/bouncen
	$mush3.scale.x=1+mod/-bouncen
	dist = sqrt(pow($mush4.position.y-get_global_mouse_position().y, 2)+pow($mush4.position.x-get_global_mouse_position().x, 2))	
	bouncen = bounce + 3*dist_calc(dist)
	$mush4.scale.y=1+mod/bouncen
	$mush4.scale.x=1+mod/-bouncen
	
	print(1+mod/-bouncen)
	
	
	pass
	
func dist_calc(num: float):
	return 2/(1+exp(-abs(0.01*num)))-1	
