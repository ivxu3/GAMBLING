extends Control

func _ready() -> void:
	if Global.rarities["M"] < 1:
		$HellokittyM.modulate = Color.BLACK
	else:
		$Label.text = "Mythical
		x %d" % Global.rarities["M"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_L.tscn")
