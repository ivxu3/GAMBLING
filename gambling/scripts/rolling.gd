extends Control

func _ready() -> void:
	Global.wfj_res = false

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_one_roll_pressed() -> void:
	Global.roll_count = 1
	get_tree().change_scene_to_file("res://scenes/random.tscn")

func _on_ten_rolls_pressed() -> void:
	Global.roll_count = 10
	get_tree().change_scene_to_file("res://scenes/random.tscn")
