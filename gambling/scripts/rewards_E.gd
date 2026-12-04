extends Control

func _ready() -> void:
	if Global.roll_results["Epic"] < 1:
		$HellokittyE.modulate = Color.BLACK
	else:
		$Label.text = "Epic
		x %d" % Global.roll_results["Epic"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_R.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_L.tscn")
