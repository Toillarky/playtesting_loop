extends CharacterBody2D


const SPEED = 150.0
var direction_to_left = true 

@onready var up: CollisionShape2D = $sword/up
@onready var down: CollisionShape2D = $sword/down
@onready var left: CollisionShape2D = $sword/left
@onready var right: CollisionShape2D = $sword/right



func _physics_process(_delta: float) -> void:

	var direction_x := Input.get_axis("left", "right")
	var direction_y := Input.get_axis("up","down")

	if Main.hurt == false :
		if direction_x and velocity.y == 0 :
			velocity.x = direction_x * SPEED
		elif direction_y and velocity.x == 0 :
			velocity.y = direction_y * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.y = move_toward(velocity.y, 0, SPEED)
	else :
		velocity.y = 0
		velocity.x = 0
	
	if velocity.x < 0 :
		$AnimationPlayer.play("idle_left")
		direction_to_left = true
	elif velocity.x > 0:
		$AnimationPlayer.play("idle_right")
		direction_to_left = false
	elif direction_to_left == true :
		$AnimationPlayer.play("idle_left")
	else :
		$AnimationPlayer.play("idle_right")
	
	move_and_slide()

func animation():
	if Input.is_action_just_pressed("attack"):
		Main.is_attacking = true
		if Input.is_action_just_pressed("up") :
			$AnimationPlayer.play("attack_up")
		elif Input.is_action_just_pressed("down") :
			$AnimationPlayer.play("attack_down")
		elif Input.is_action_just_pressed("right") :
			$AnimationPlayer.play("attack_right")
		else :
			$AnimationPlayer.play("attack_left")
	else :
		if velocity.x < 0 or direction_to_left == true:
			$AnimationPlayer.play("idle_left")
			direction_to_left = true
		elif velocity.x > 0 or direction_to_left == false :
			$AnimationPlayer.play("idle_right")
			direction_to_left = false
