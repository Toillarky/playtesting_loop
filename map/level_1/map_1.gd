extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var green_pc: AnimatedSprite2D = $green_pc
@onready var marker_green: Marker2D = $green_pc/Marker2D
@onready var red_pc: AnimatedSprite2D = $red_pc
@onready var marker_red: Marker2D = $red_pc/Marker2D
@onready var blue_pc: AnimatedSprite2D = $blue_pc
@onready var marker_blue: Marker2D = $blue_pc/Marker2D
@onready var spawn: Marker2D = $spawn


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
	green_pc.play("default")
	if green_pc_validated == true :
		tp_what_pc()
		validated_pc()
		Main.read_data = false


func _process(_delta: float) -> void:
	distance_green = player.global_position.distance_to(green_pc.global_position)
	distance_red = player.global_position.distance_to(red_pc.global_position)
	distance_blue = player.global_position.distance_to(blue_pc.global_position)
	
	if distance_green <= 50 and Input.is_action_just_pressed("interact") :
		Main.what_pc = "green_pc"
		Main.room_number = 1.0
		get_tree().change_scene_to_file("res://map/level_1/map_1-1.tscn")
	elif distance_red <= 50 and Input.is_action_just_pressed("interact"):
		pass
	elif distance_blue <= 50 and Input.is_action_just_pressed("interact"):
		pass




func tp_what_pc():
	if Main.what_pc == "green_pc" :
		player.global_position = marker_green.global_position
	if Main.what_pc == "red_pc" :
		player.global_position = marker_red.global_position
	if Main.what_pc == "blue_pc" :
		player.global_position = marker_blue.global_position
	else : 
		player.global_position = spawn.global_position

func validated_pc():
	if green_pc_validated == true :
		green_pc.play("validated")
	if red_pc_validated == true :
		red_pc.play("validated")
	if blue_pc_validated == true : 
		blue_pc.play("validated")
