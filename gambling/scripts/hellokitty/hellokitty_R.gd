extends Control

func _ready() -> void:
	if Global.hellokitty["R"] < 1:
		$HellokittyR.modulate = Color.BLACK
	else:
		$Label.text = "Rare
		x %d" % Global.hellokitty["R"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_C.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_E.tscn")
