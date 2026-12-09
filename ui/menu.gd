extends Control
@onready var FadeSquare: ColorRect = $FadeSquare

func _ready() -> void:
	FadeSquare.modulate.a = 0.0

func _process(_delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	fade_in()
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://map/level_1/map_1.tscn")

func _on_credit_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/credit.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func fade_in() -> void :
	var tween = create_tween()
	tween.tween_property(FadeSquare, "modulate:a", 1.0, 0.5)
