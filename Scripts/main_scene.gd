extends Node2D

@onready var background = %backgound
@onready var character_sprite = %character_sprite
@onready var dialog_ui = %DialogUI
@onready var next_sentence_Sound = %NextSentenceSound

var dialog_index : int = 0

var dialog_lines : Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#dialog_dialog
	dialog_lines = load_dialog("res://story/stoy_01.json")
	dialog_ui.animation_done.connect(_on_animation_done)
	dialog_ui.choice_selected.connect(_on_choice_selected)
	dialog_index = 0
	process_current_line()
	
func _input(event: InputEvent) -> void:
	var line = dialog_lines[dialog_index]
	var has_choices = line.has("choices")
	if event.is_action_pressed("next_line") and not has_choices:
		if dialog_ui.animete_text:
			dialog_ui.skip_text_animation()
		else:
			if dialog_index < len(dialog_lines) - 1:
				dialog_index += 1
				next_sentence_Sound.play()
				process_current_line()


func process_current_line():
	if dialog_index >= dialog_lines.size() or dialog_index < 0:
		printerr("Error: dialog_index out of bounds :  ", dialog_index)
		return
	var line = dialog_lines[dialog_index]
	
	if line.has("next_scence"):
		return
	#check if we need to change bg
	if line.has("backgound"):
		
		var backgound_file = "res://img_bg" + line["backgound"] + ".png"
		background.texture = load(backgound_file)
		dialog_index += 1
		process_current_line()
		pass
	#check if this goto command 
	if line.has("goto"):
		dialog_index = get_anchor_position(line["goto"])
		process_current_line()
		return
	
	#check if this is just an anchor declaration (notdisplayable content
	if line.has("anchor"):
		dialog_index +=1
		process_current_line()
		return
	if line.has("show_character"):
		var character_name = Character.get_enum_from_string(line["show_character"])
		character_sprite.change_character(character_name, false , line.get("expression", ""))
	elif line.has("speaker"):
		var character_name = Character.get_enum_from_string(line["speaker"])
		character_sprite.change_character(character_name, true, line.get("expression", ""))
		
		
	if line.has("choices"):
		#display choices
		dialog_ui.display_choices(line["choices"])
		
	elif  line.has("text"):
		var speaker_name = Character.get_enum_from_string(line["speaker"])
		dialog_ui.change_line(speaker_name, line["text"])
	else:
		dialog_index += 1
		process_current_line()
		return


func get_anchor_position(anchor: String):
	#find anchor entry with matching name
	for i in range(dialog_lines.size()):
		if dialog_lines[i].has("anchor") and dialog_lines[i]["anchor"] == anchor:
			return i
			
	#anchor not found
	printerr("Eror: not find anchor '" + anchor + "'")
	return null


func load_dialog(file_path):
	if not FileAccess.file_exists(file_path):
		printerr("Eror: file dose not exist", file_path)
		return null
	#opem the file
	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		printerr("Eror: failed to open file: ", file_path)
		return null
	
	#read the content as text
	var content = file.get_as_text()
	
	#parse the JSON
	var json_conternt = JSON.parse_string(content)
	
	if json_conternt == null:
		printerr("Eror: failed to parse JSON from file:", file_path)
		return null
	
	return json_conternt
	
func _on_animation_done():
	character_sprite.play_idle_animation()
	
#12:14

func _on_choice_selected(anchor: String):
	dialog_index = get_anchor_position(anchor)
	process_current_line()
	next_sentence_Sound.play()
