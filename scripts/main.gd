extends Node2D

var bmp = 90
var start = false
var timer = 0
var whoosh = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer = timer + delta
	if timer>0.8 && $audio/whoo.playing == false && whoosh == 0:
		$audio/whoo.play()
		whoosh = 1
	$eiris/Camera2D.start = start
	if timer > 1 && abs($eiris/Camera2D.position.y) < 500:
		start = true
	if start && $audio/cipher.playing == false:
		$audio/cipher.play()

func dist_calc(num: float):
	return 7/(1+exp(-0.01*num))-7	
