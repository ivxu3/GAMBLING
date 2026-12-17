extends Node2D

func _ready() -> void:
	label()
	await get_tree().create_timer(10.5).timeout
	await get_tree().process_frame
	get_tree().change_scene_to_file("res://scenes/menu.tscn")

func label():
	$CenterContainer/Label.text = "DISCLAIMER NOTICE"
	await get_tree().create_timer(2.5).timeout
	var tween = create_tween()
	tween.tween_property($CenterContainer/Label, "modulate:a", 0.0, 0.75)
	await tween.finished
	$CenterContainer/Label.text = "
	READ BEFORE PLAYING!!!
	
	WE ARE NOT RESPONSIBLE FOR ANY GAMBLING ADDICTIONS
	PLAY THIS GAME RESPONSIBLY
	EXPECT TO GAMBLE A LOT
	AT LEAST WE DON'T HAVE CURRENCY (yet)
	"
	tween = create_tween()
	tween.tween_property($CenterContainer/Label, "modulate:a", 1.0, 0.75)
	await get_tree().create_timer(6).timeout
	tween = create_tween()
	tween.tween_property($Whitescreen, "modulate:a", 0.0, 0.75)
	tween = create_tween()
	tween.tween_property($CenterContainer/Label, "modulate:a", 0.0, 0.75)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
