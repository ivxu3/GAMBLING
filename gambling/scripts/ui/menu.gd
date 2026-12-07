extends Control

func _on_roll_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_rewards_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/rewards.tscn")
