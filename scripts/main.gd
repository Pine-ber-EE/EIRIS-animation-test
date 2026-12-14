extends Node2D

var bmp = 75
var start = true
var timer = 0
var whoosh = 0
var scroll = true


func _ready() -> void:
	start = Global.start
	scroll = Global.scroll
	whoosh = Global.whoosh
	$eiris.show()
	$layer8.show()
	$eiris.rotation = 0


func _process(delta: float) -> void:
	Global.whoosh = whoosh
	Global.scroll = scroll
	Global.start = start
	timer = timer + delta
	if Input.is_action_just_pressed("ui_accept"):
		scroll = true
		$eiris/Camera2D.scroll = true
		timer = 0
	
	if scroll&& timer>0.8 && $audio/whoo.playing == false && whoosh == 0:
		$audio/whoo.play()
		whoosh = 1
	$eiris/Camera2D.start = start
	$CPUParticles2D.start = start
	if scroll && timer > 1 && abs($eiris/Camera2D.position.y) < 500:
		start = true
	if start && $audio/cipher.playing == false:
		$audio/cipher.play()
		$layer3.timer = 0

func dist_calc(num: float):
	return 7/(1+exp(-0.01*num))-7	


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/drifts.tscn")
	pass # Replace with function body.
