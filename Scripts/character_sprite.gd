extends Node2D

@onready var sprite = $AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func change_character(charcter_name : Character.Name, is_talking : bool, expression: String):
	var sprite_frames = Character.CHARACTER_DETAILS[charcter_name]["sprite_frames"]
	var stance = "talking" if is_talking else "idle"
	var animation_name = expression + "-" + stance if expression else stance
	
	# if the cha has sprite_frames update animation_sprite and plat animation
	if sprite_frames:
		sprite.sprite_frames = sprite_frames
		if sprite.sprite_frames.has.animation(animation_name):
			sprite.play(animation_name)
		else:
			sprite.play(stance)
	else:
		play_idle_animation()

func play_idle_animation():
	var last_animation = sprite.animation
	if last_animation and not last_animation.ends_with("idle"):
		var idle_expression = last_animation.replace("talking", "idle")
		if sprite.sprite_frames.has_animation(idle_expression):
			sprite.play(idle_expression)
		else:
			sprite.play("idle")
	sprite.play("idle")
