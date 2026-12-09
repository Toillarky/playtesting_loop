extends CharacterBody2D

@onready var monster: AnimatedSprite2D = $AnimatedSprite2D
@onready var monster_colid: CollisionShape2D = $CollisionShape2D

var distance = 50

func _process(_delta: float) -> void:
	distance = monster.global_position.distance_to(Main.game_player_position)
	if Main.is_attacking == true :
		if distance <= 20 :
			monster.visible = false
	elif distance <= 10 :
		Main.hurt = true
