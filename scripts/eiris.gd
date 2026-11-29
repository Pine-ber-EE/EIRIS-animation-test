extends Node2D

var timer = 0
var interval = randf_range(1,5)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer = timer + delta
	if timer>interval:
		$"blink anim".play("default")
		timer = 0
		interval = randf_range(1,5)
