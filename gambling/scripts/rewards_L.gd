extends Control

func _ready() -> void:
	if Global.roll_results["Legendary"] < 1:
		$HellokittyL.modulate = Color.BLACK
	else:
		$Label.text = "Legendary
		x %d" % Global.roll_results["Legendary"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_E.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_M.tscn")
