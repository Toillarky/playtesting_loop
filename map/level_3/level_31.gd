extends Node2D

var green_pc_go = "res://map/level_3/game_313.tscn"
var red_pc_go = "res://map/level_3/game_311.tscn"
var blue_pc_go = "res://map/level_3/game_312.tscn"

var next_room = "res://map/level_3/level_3.tscn"
var previous_room = "res://map/level_3/level_3.tscn"

var green_key_val = Key.green_key_31
var red_key_val = Key.red_key_31
var blue_key_val = Key.blue_key_31

var room = 1.0

#==============================================================================#

@onready var player: CharacterBody2D = $Player
@onready var green_pc: AnimatedSprite2D = $green_pc
@onready var marker_green: Marker2D = $green_pc/Marker2D
@onready var red_pc: AnimatedSprite2D = $red_pc
@onready var marker_red: Marker2D = $red_pc/Marker2D
@onready var blue_pc: AnimatedSprite2D = $blue_pc
@onready var marker_blue: Marker2D = $blue_pc/Marker2D
@onready var enter_marker: Marker2D = $door/enter_marker
@onready var exit_marker: Marker2D = $door/exit_marker

@onready var green_door: TileMapLayer = $door_lock/green_door
@onready var red_door: TileMapLayer = $door_lock/red_door
@onready var blue_door: TileMapLayer = $door_lock/blue_door

@onready var MUSIC = $AudioStreamPlayer2D
@onready var SFX = $SFXplayer
@onready var key: AnimatedSprite2D = $key


var distance_green = 1000
var distance_red = 1000
var distance_blue = 1000

var green_pc_validated: bool = false
var red_pc_validated: bool = false
var blue_pc_validated: bool = false

var green_key = false
var blue_key = false
var red_key = false

func _ready() -> void:
	MUSIC.play()
	tp_what_pc()
	green_pc.play("default")
	red_pc.play("default")
	blue_pc.play("default")
	if green_key_val == true :
		green_pc.play("validated")
		green_door.enabled = false
	if red_key_val == true :
		red_pc.play("validated")
		red_door.enabled = false
	if blue_key_val == true : 
		blue_pc.play("validated")
		blue_door.enabled = false


func _process(_delta: float) -> void:
	distance_green = player.global_position.distance_to(green_pc.global_position)
	distance_red = player.global_position.distance_to(red_pc.global_position)
	distance_blue = player.global_position.distance_to(blue_pc.global_position)
	
	if distance_green <= 50 and Input.is_action_just_pressed("interact") :
		Main.what_pc = "green_pc"
		Main.room_number = room
		SFX.play()
		await  get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file(green_pc_go)
	elif distance_red <= 50 and Input.is_action_just_pressed("interact"):
		Main.what_pc = "red_pc"
		Main.room_number = room
		SFX.play()
		await  get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file(red_pc_go)
	elif distance_blue <= 50 and Input.is_action_just_pressed("interact"):
		Main.what_pc = "blue_pc"
		Main.room_number = room
		SFX.play()
		await  get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file(blue_pc_go)

func tp_what_pc():
	if Main.what_pc == "green_pc": 
		player.global_position = marker_green.global_position
	elif Main.what_pc == "red_pc":
		player.global_position = marker_red.global_position
	elif Main.what_pc == "blue_pc":
		player.global_position = marker_blue.global_position
	else :
		player.global_position = enter_marker.global_position


func _on_exit_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") :
		Main.what_pc = "spawn"
		get_tree().change_scene_to_file(next_room)

func _on_enter_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") :
		get_tree().change_scene_to_file(previous_room)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		key.play("colect")
		SFX.play()
		Key.green_key_3 = true
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_file(previous_room)
