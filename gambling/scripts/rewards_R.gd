extends Control

func _ready() -> void:
	if Global.roll_results["Rare"] < 1:
		$HellokittyR.modulate = Color.BLACK
	else:
		$Label.text = "Rare
		x %d" % Global.roll_results["Rare"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_C.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_E.tscn")
