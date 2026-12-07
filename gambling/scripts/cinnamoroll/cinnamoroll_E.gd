extends Control

func _ready() -> void:
	$CinnamorollE.modulate = Color.BLACK
	
func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_R.tscn")

func _on_next_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_L.tscn")
