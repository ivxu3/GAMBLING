extends Control

func _ready() -> void:
	if check(Global.hellokitty) == true:
		$"Hello Kitty".text = "Hello Kitty"
	else:
		$"Hello Kitty".text = "???"
	$Cinnamoroll.text = "???"

func check(dict: Dictionary) -> bool:
	for key in dict:
		var value = dict[key]
		if value is int and value > 0:
			return true
	return false

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func _on_hello_kitty_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/hellokitty/hellokitty_C.tscn")

func _on_cinnamoroll_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards/cinnamoroll/cinnamoroll_C.tscn")
