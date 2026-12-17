extends Control

const ORDER = ["C", "R", "E", "L", "M"]
const NAMES = {"C": "Common", "R": "Rare", "E": "Epic", "L": "Legendary", "M": "Mythical"}

var index : int = 0

func _ready() -> void:
	index = max(ORDER.find(Global.selected_rarity), 0) # Opens on the rarity that was clicked
	show_reward()

func show_reward() -> void:
	var character = Global.selected_character
	var rarity = ORDER[index]
	var count = Global.collection[character][rarity]

	$Character.texture = load("res://sprites/characters/%s/%s_%s.png" % [character, character, rarity])
	$Character.position.y = 430 if $Character.texture.get_height() > 460 else 540 # Additional line for taller sprites
	$Character.modulate = Color.BLACK if count < 1 else Color.WHITE
	$Label.text = "???\n???" if count < 1 else "%s\nx %d" % [NAMES[rarity], count]
	$"Next Button".visible = index < ORDER.size() - 1

func _on_next_button_pressed() -> void:
	index += 1
	show_reward()

func _on_return_button_pressed() -> void:
	if index == 0:
		get_tree().change_scene_to_file("res://scenes/rewards/rewards.tscn")
	else:
		index -= 1
		show_reward()

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/rewards.tscn")
