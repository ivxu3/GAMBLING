extends Control

func _ready() -> void:
	$CinnamorollC.modulate = Color.BLACK

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/rewards.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_R.tscn")
