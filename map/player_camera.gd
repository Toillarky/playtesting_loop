extends Camera2D

@onready var ground: TileMapLayer = $"../TileMapLayer"
@onready var player: CharacterBody2D = $"../Player"
@onready var FadeSquare: ColorRect = $"../FadeSquare"

var horizontal_dead_zone: int = 20
var vertical_dead_zone: int = 20
var follow_speed: float = 15000.0

func _ready() -> void:
	setup_camera_limits()
	await get_tree().create_timer(0.1).timeout
	
	follow_speed = 150.0
	FadeSquare.modulate.a = 1.0
	FadeSquare.visible = true
	fade_out()


func _physics_process(delta: float) -> void:
	update_camera_position(delta)

func setup_camera_limits():
	global_position = player.global_position
	FadeSquare.global_position = player.position
	
	
	var used_rect = ground.get_used_rect()
	var cell_size = ground.tile_set.tile_size
	var map_width = used_rect.size.x * cell_size.x
	var map_height = used_rect.size.y * cell_size.y
	
	limit_left = used_rect.position.x * cell_size.x
	limit_right = limit_left + map_width
	limit_top = used_rect.position.y * cell_size.y
	limit_bottom = limit_top + map_height
	
	print("TileMap Limit: ", limit_left,",", limit_right,",", limit_top,",", limit_bottom)



func update_camera_position(delta):
	if not player:
		return
	
	var player_pos = player.global_position
	var camera_pos = global_position
	var fade_pos = FadeSquare.global_position

	
	var target_pos = camera_pos
	var target_fade = fade_pos

	
	if abs(player_pos.x - camera_pos.x) > horizontal_dead_zone :
		target_pos.x = player_pos.x
		target_fade.x = player_pos.x

		
	if player_pos.y < camera_pos.y - vertical_dead_zone :
		target_pos.y = player_pos.y
	elif player_pos.y > camera_pos.y + vertical_dead_zone :
		target_pos.y = player_pos.y
	
	position.x = move_toward(position.x, target_pos.x, follow_speed * delta)
	FadeSquare.global_position.x = move_toward(position.x, target_fade.x, follow_speed * delta)
	#BlackSquareLeft1.global_position.x = move_toward(BlackSquareLeft1.global_position.x, target_fade.x, follow_speed * delta)
	#BlackSquareRight.global_position.x = move_toward(BlackSquareRight.global_position.x, target_sqrR.x, follow_speed * delta)
	#BlackSquareLeft2.global_position.x = move_toward(BlackSquareLeft2.global_position.x, target_sqrL2.x, follow_speed * delta)
	
	if player_pos.y > camera_pos.y :
		position.y = move_toward(position.y, target_pos.y, player.velocity.y * delta)
		FadeSquare.global_position.y = move_toward(FadeSquare.global_position.y, target_fade.y, player.velocity.y * delta)
	else: 
		position.y = move_toward(position.y, target_pos.y, follow_speed * delta)
		FadeSquare.global_position.y = move_toward(FadeSquare.global_position.y, target_pos.y, follow_speed * delta)

func fade_in() -> void :
	var tween = create_tween()
	tween.tween_property(FadeSquare, "modulate:a", 1.0, 0.5)

func fade_out() -> void :
	var tween = create_tween()
	tween.tween_property(FadeSquare, "modulate:a", 0.0, 0.5)
