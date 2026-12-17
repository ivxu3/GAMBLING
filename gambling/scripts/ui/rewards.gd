extends Control

func _ready() -> void: # Makes one button for each character
	for id in Global.CHARACTERS:
		var button = Button.new()
		button.text = Global.CHARACTERS[id] if check(Global.collection[id]) else "???"
		button.custom_minimum_size = Vector2(232, 86)
		button.add_theme_font_size_override("font_size", 32)
		button.pressed.connect(open_character.bind(id))
		$CharacterButtons.add_child(button)

func check(dict: Dictionary) -> bool:
	for key in dict:
		var value = dict[key]
		if value is int and value > 0:
			return true
	
	return false

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func open_character(id: String) -> void:
	Global.selected_character = id
	Global.selected_rarity = "C"
	get_tree().change_scene_to_file("res://scenes/rewards/reward_view.tscn")
