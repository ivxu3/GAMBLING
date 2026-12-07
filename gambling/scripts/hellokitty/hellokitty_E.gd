extends Control

func _ready() -> void:
	if Global.rarities["E"] < 1:
		$HellokittyE.modulate = Color.BLACK
	else:
		$Label.text = "Epic
		x %d" % Global.rarities["E"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_R.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_L.tscn")
