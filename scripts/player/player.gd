extends CharacterBody2D
class_name Player

@export var walk_speed: int
var input_direction: Vector2

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if input_direction.x != 0:
		animated_sprite_2d.flip_h = true if input_direction.x < 0 else false
	
	if input_direction.length() == 0:
		animated_sprite_2d.play("idle")
	else:
		animated_sprite_2d.play("walk_right")


func _physics_process(delta: float) -> void:
	input_direction = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"), 
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up") 
		).normalized()
	
	velocity = input_direction * walk_speed
	
	move_and_slide()
