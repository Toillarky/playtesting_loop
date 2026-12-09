extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var green_pc: AnimatedSprite2D = $green_pc
@onready var red_pc: AnimatedSprite2D = $red_pc
@onready var blue_pc: AnimatedSprite2D = $blue_pc

var distance = 1000

var green_pc_validated: bool = false
var red_pc_validated: bool = false
var blue_pc_validated: bool = false

func _ready() -> void:
	green_pc.play("default")
	

func _process(_delta: float) -> void:
	distance = player.global_position.distance_to(green_pc.global_position)
	if Input.is_action_just_pressed("interact"):
		Main.read_data = true


func validated_pc():
	if green_pc_validated == true :
		green_pc.play("validated")
	if red_pc_validated == true :
		red_pc.play("validated")
	if blue_pc_validated == true : 
		blue_pc.play("validated")
