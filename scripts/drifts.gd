extends Node2D

var snowtimer = 0
var rand = randf_range(0,0.4)
var direction = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$snow2.snow.connect(heavysnow, true)
	$snow2.nosnow.connect(heavysnow, false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	snowtimer = delta+snowtimer
	$eiris/Camera2D.start = true
	$eiris/Camera2D.follow = true
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	print(get_node("root/main"))
	
func heavysnow(a: bool, delta: float):
	print(a)
	if a:
		if snowtimer > rand:
			snowtimer = 0
			rand = randf_range(0,0.4)
			direction = direction *-1
		var rotate = randf_range(0.2*delta*direction, 0.3*delta*direction)
		$eiris.rotate(rotate)
		if $eiris.rotation < -3:
			direction = 1
		elif $eiris.rotation > 0:
			direction = -1
		print($eiris.rotation)
	else:
		$eiris.rotate($eiris.rotation*-1*0.02)
