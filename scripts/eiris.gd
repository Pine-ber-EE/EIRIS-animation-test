extends Node2D

var timer = 0
var interval = randf_range(1,5)

func _process(delta: float) -> void:
	timer = timer + delta
	if timer>interval:
		$"blink anim".play("default")
		timer = 0
		interval = randf_range(1,5)
