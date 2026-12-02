extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.roll_results["Common"] < 1:
		$HellokittyC.modulate = Color.BLACK
	else:
		$Label.text = "x %d" % Global.roll_results["Common"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_R.tscn")
