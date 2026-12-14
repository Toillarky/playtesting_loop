extends Node2D

var level_at_top = "res://map/level_3/level_32.tscn"



var have_key = false
@onready var player: CharacterBody2D = $Player
@onready var FadeSquare: ColorRect = $FadeSquare
@onready var player_camera: Camera2D = $player_camera
@onready var monster: CharacterBody2D = $monster
@onready var marker: Marker2D = $FadeSquare/Marker2D
@onready var key: AnimatedSprite2D = $key
@onready var monster2: CharacterBody2D = $monster2

@onready var SFX = $SFXplayer

var distance_1 = 50
var distance_2 = 50

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	Main.game_player_position = player.global_position
	if Input.is_action_just_pressed("ui_cancel"):
		Main.hurt = false
		get_tree().change_scene_to_file(level_at_top)
		
	if have_key == true :
		get_tree().change_scene_to_file(level_at_top)
	
	if Main.hurt == true and Input.is_action_just_pressed("interact"):
		Main.hurt = false
		get_tree().reload_current_scene()
	
	
	distance_1 = monster.global_position.distance_to(Main.game_player_position)
	distance_2 = monster2.global_position.distance_to(Main.game_player_position)
	if distance_1 <= 10 or distance_2 <= 10:
		Main.hurt = true
		player.global_position = marker.global_position
		print("hurt")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("game_player"):
		key.play("colect")
		SFX.play()
		Key.green_key_32 = true
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_file(level_at_top)
		
