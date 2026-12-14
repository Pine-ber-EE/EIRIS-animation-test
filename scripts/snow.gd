extends CPUParticles2D

var timer = 0
var timebetween = randf_range(10, 15)
signal snow
signal nosnow

#stormtimer
var stormt = 5


func _ready() -> void:
	amount = 3000


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer = timer + delta
	stormt = stormt + delta
	if timer>timebetween:
		timer = 0
		stormt = 0
		timebetween = randf_range(13, 18)
	storm(delta)
		
func storm(delta: float):
	if stormt < 3:
		emitting = true
		snow.emit(true, delta)
	else:
		emitting = false
		nosnow.emit(false, delta)
	pass
