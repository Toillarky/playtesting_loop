extends Control
@onready var FadeSquare: ColorRect = $FadeSquare

func _ready() -> void:
	FadeSquare.modulate.a = 0.0

func _process(_delta: float) -> void:
	pass

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://map/level_1/level_1.tscn")

func _on_credit_pressed() -> void:
	get_tree().change_scene_to_file("res://ui/credit.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
