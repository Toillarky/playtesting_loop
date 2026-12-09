extends Node2D

var have_key = false
@onready var player: CharacterBody2D = $Player
@onready var FadeSquare: ColorRect = $FadeSquare
@onready var player_camera: Camera2D = $player_camera
@onready var monster: CharacterBody2D = $monster
@onready var marker: Marker2D = $FadeSquare/Marker2D
@onready var key: AnimatedSprite2D = $key

var distance_1 = 50

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	Main.game_player_position = player.global_position
	if Input.is_action_just_pressed("ui_cancel"):
		Main.hurt = false
		get_tree().change_scene_to_file("res://map/level_1/map_1.tscn")
	
	if have_key == true :
		get_tree().change_scene_to_file("res://map/level_1/map_1.tscn")
	
	if Main.hurt == true and Input.is_action_just_pressed("interact"):
		Main.hurt = false
		get_tree().reload_current_scene()
	
	
	distance_1 = monster.global_position.distance_to(Main.game_player_position)
	if Main.is_attacking == true :
		if distance_1 <= 20 :
			monster.visible = false
	elif distance_1 <= 10 :
		Main.hurt = true
		player.global_position = marker.global_position
		print("hurt")

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("game_player"):
		Main.hurt = true
		player.global_position = marker.global_position
		print("hurt")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("game_player"):
		key.play("colect")
