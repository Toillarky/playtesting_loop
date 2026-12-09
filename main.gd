extends Node

var room_number: float = 1
var what_pc: String = ""
var read_data: bool = false

var is_attacking: bool = false
var game_player_position: Vector2
var hurt = false

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if read_data == true :
		room_select() # reload played scene
	
	
	if is_attacking == true :
		await get_tree().create_timer(0.5).timeout
		is_attacking = false


func room_select():
	if room_number == 1 :
		get_tree().change_scene_to_file("res://map/map_1.tscn")
	elif room_number == 2 :
		get_tree().change_scene_to_file("res://map/map_2.tscn") 

func pc_select():
	if what_pc == "green_pc" :
		pass
