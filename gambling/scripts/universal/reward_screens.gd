extends Control

var prefix = ""
var suffix = ""

func _ready() -> void:
	if Global.rarities["C"] < 1:
		$HellokittyC.modulate = Color.BLACK
	else:
		$Label.text = "Common
		x %d" % Global.rarities["C"]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/rewards.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_R.tscn")
