extends Control

func _ready() -> void:
	$CinnamorollR.modulate = Color.BLACK

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_C.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_E.tscn")
