extends Control

signal animation_done
signal choice_selected

const  ChoiceButtonScene = preload("res://Scene/player_choice.tscn") 

@onready var dialog_line = %Dialogline
@onready var speaker_name = %SpeakerName
@onready var choice_list = %Choicelist
@onready var text_sound = %TextPlaySound
@onready var text_timer = %TextTimer
@onready var Sentence_Pause_Timer = %SentencePauseTimer
@onready var box_dialog = $all_dialog_box

const ANIMATION_SPEED : int = 30
const NO_SOUND_CHARS : Array = [".","!","?"]
var animete_text : bool = false
var current_visible_characters : int = 0
var current_charater_details : Dictionary 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#connect singnals
	text_timer.timeout.connect(_on_text_blip_timeout)
	Sentence_Pause_Timer.timeout.connect(_on_sentence_pause_timeout)
	#Hide the choice list
	choice_list.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if animete_text and Sentence_Pause_Timer.is_stopped():
		if dialog_line.visible_ratio < 1:
			dialog_line.visible_ratio += (1.0/dialog_line.text.length()) * (ANIMATION_SPEED * delta)
			if dialog_line.visible_characters > current_visible_characters:
				current_visible_characters = dialog_line.visible_characters
				var current_char = dialog_line.text[current_visible_characters - 1]
				if current_visible_characters < dialog_line.text.length():
					var next_char = dialog_line.text[current_visible_characters]	
					if NO_SOUND_CHARS.has(current_char) and next_char == " ":
						text_timer.stop()
						Sentence_Pause_Timer.start()

		else:
			animete_text = false
			text_timer.stop()
			animation_done.emit()

func change_line(character_name: Character.Name, line: String):
	current_charater_details = Character.CHARACTER_DETAILS[character_name]
	speaker_name.text =current_charater_details["name"]
	current_visible_characters = 0
	dialog_line.text = line
	dialog_line.visible_characters = 0
	animete_text = true
	text_timer.start()
	
func  display_choices(choices: Array):
	#claer any existing choices fist
	for child in choice_list.get_children():
		child.queue_free()
	#create new bottom for each choice
	for choice in choices:
		var choice_buttom = ChoiceButtonScene.instantiate() 
		choice_buttom.text = choice["text"]
		choice_buttom.pressed.connect(_on_choice_button_pressed.bind(choice["goto"]))
		#add botton
		choice_list.add_child(choice_buttom)
		
	# show choice list
	box_dialog.hide()
	choice_list.show()
func skip_text_animation():
	dialog_line.visible_ratio = 1

func _on_choice_button_pressed(anchor: String):
	choice_selected.emit(anchor)
	box_dialog.show()
	choice_list.hide()

func _on_text_blip_timeout():
	text_sound.play_sound(current_charater_details)


func _on_sentence_pause_timeout():
	text_timer.start()
