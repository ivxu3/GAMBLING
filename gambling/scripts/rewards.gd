extends Control

func _ready() -> void:
	$Common.text = "Common: %d" % Global.roll_results["Common"]
	$Rare.text = "Rare: %d" % Global.roll_results["Rare"]
	$Epic.text = "Epic: %d" % Global.roll_results["Epic"]
	$Legendary.text = "Legendary: %d" % Global.roll_results["Legendary"]
	$Mythical.text = "Mythical: %d" % Global.roll_results["Mythical"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_next_button_pressed() -> void:
	pass # Replace with function body.
