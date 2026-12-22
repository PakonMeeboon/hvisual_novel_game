extends AudioStreamPlayer

const  sounds : Dictionary = {
	"male" : preload("res://assets/sounds/blip_sounds/index-message_deep.mp3"),
	"female" : preload("res://assets/sounds/blip_sounds/index-message_beep_tick.mp3")
	
}

func play_sound(character_details : Dictionary):
	var character_gender = character_details["gender"]
	stream = sounds[character_gender]
	play()
