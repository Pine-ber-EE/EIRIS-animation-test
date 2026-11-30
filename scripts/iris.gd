extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	velocity.y = 0
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		var dist = 11
		if position.x<dist && position.x>-1*dist:
			velocity.x = direction * SPEED
		else:
			velocity.x = 0
	else:
		if position.x>0.1:
			velocity.x = 20*dist_calc(position.x)*-SPEED
		elif position.x<-0.1:
			velocity.x = 20*dist_calc(position.x)*SPEED
	
	move_and_slide()
	
func dist_calc(num: float):
	return 2/(1+exp(-abs(0.01*num)))-1	
