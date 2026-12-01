extends Node2D

@onready var sprite = $AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func change_character(charcter_name : Character.Name, is_talking : bool = true):
	var sprite_frames = Character.CHARACTER_DETAILS[charcter_name]["sprite_frames"]
	if sprite_frames:
		sprite.sprite_frames = sprite_frames
		if is_talking:
			sprite.play("talking")
		else:
			sprite.play("idle")
	else:
		sprite.play("idle")

func play_idle_animation():
	sprite.play("idle")
