extends Control

func _ready() -> void:
	if Global.hellokitty["L"] < 1:
		$HellokittyL.modulate = Color.BLACK
	else:
		$Label.text = "Legendary
		x %d" % Global.hellokitty["L"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_E.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_M.tscn")
