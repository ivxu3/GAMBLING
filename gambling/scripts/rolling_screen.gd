extends Control

signal roll_amount(count)

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_one_roll_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/random.tscn")
	roll_amount.emit(1)

func _on_ten_rolls_pressed() -> void:
	pass # Replace with function body.
