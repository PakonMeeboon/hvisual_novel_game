extends Control

signal animation_done
signal choice_selected

const  ChoiceButtonScene = preload("res://Scene/player_choice.tscn") 

@onready var dialog_line = %Dialogline
@onready var speaker_name = %SpeakerName
@onready var choice_list = %Choicelist

const ANIMATION_SPEED : int = 30
var animete_text : bool = false
var current_visible_characters : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Hide the choice list
	choice_list.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if animete_text:
		if dialog_line.visible_ratio < 1:
			dialog_line.visible_ratio += (1.0/dialog_line.text.length()) * (ANIMATION_SPEED * delta)
			current_visible_characters = dialog_line.visible_characters
		else:
			animete_text = false
			animation_done.emit()

func change_line(character_name: Character.Name, line: String):
	speaker_name.text = Character.CHARACTER_DETAILS[character_name]["name"]
	current_visible_characters = 0
	dialog_line.text = line
	dialog_line.visible_characters = 0
	animete_text = true
	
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
	choice_list.show()
func skip_text_animation():
	dialog_line.visible_ratio = 1

func _on_choice_button_pressed(anchor: String):
	choice_selected.emit(anchor)
	choice_list.hide()
