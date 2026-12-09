class_name Character
extends Node


enum Name {
	STICK,
	APPLE
	
}

const  CHARACTER_DETAILS : Dictionary = {
	Name.STICK: {
		"name": "stick",
		"gender" : "female",
		"sprite_frames" : preload("res://sprites/stick/stick_sprite_frames.tres")
	},
	Name.APPLE: {
		"name": "apple",
		"gender" : "male",
		"sprite_frames" : preload("res://sprites/apple/apple_sprite_frames.tres")
	}
	
}

static func get_enum_from_string(string_value: String) -> int:
	var upper_string = string_value.to_upper()
	if Name.has(upper_string):
		return Name[upper_string]
	else:
		push_error("Invalid Character name: " + string_value)
		return -1  
	

# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
