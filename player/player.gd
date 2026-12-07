extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -400.0
var idle = 1

func _physics_process(_delta: float) -> void:

	var direction_x := Input.get_axis("left", "right")
	var direction_y := Input.get_axis("up", "down")
	
	if direction_x and velocity.y == 0:
		velocity.x = direction_x * SPEED
	elif direction_y and velocity.x == 0 :
		velocity.y = direction_y * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	if Input.is_action_just_pressed("interact"):
		pass
	
	move_and_slide()
	animation()

func animation():
	if velocity.y < 0:
		$AnimationPlayer.play("move_up")
		idle = 0
	elif velocity.y > 0:
		$AnimationPlayer.play("move_down")
		idle = 1
	elif velocity.x < 0:
		$AnimationPlayer.play("move_left")
		idle = 2
	elif velocity.x > 0:
		$AnimationPlayer.play("move_right")
		idle = 3
	else :
		if idle == 0:
			$AnimationPlayer.play("idle_up")
		elif idle == 1:
			$AnimationPlayer.play("idle_down")
		elif idle == 2:
			$AnimationPlayer.play("idle_left")
		else:
			$AnimationPlayer.play("idle_right")
