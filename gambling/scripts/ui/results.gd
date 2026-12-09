extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var playing_animation : bool = false

func _ready() -> void: #Determines if you did 1 or 10 rolls then plays an animation
	if Global.last_rolls.size() <= 1:
		single_result(Global.roll_result)
	else:
		multiple_results(Global.last_rolls)

func _process(_delta: float) -> void:
	if playing_animation == true:
		$"0".visible = false
		$"Mystery Bag".visible = true
		$"Blind Box".visible = true
		$"Return Button".visible = false
	else:
		$"0".visible = true
		$"Mystery Bag".visible = false
		$"Blind Box".visible = false
		$"Return Button".visible = true

func single_result(roll): # Single roll behavior
	$"1".visible = false
	$"2".visible = false
	$"3".visible = false
	$"4".visible = false
	$"5".visible = false
	$"6".visible = false
	$"7".visible = false
	$"8".visible = false
	$"9".visible = false
	$"0".scale = Vector2(1, 1)
	$"0".position = Vector2(960, 650)
	$"0".texture = get_texture(roll)
	
	playing_animation = true
	animation_player.play("box unopening")
	await animation_player.animation_finished
	playing_animation = false

func multiple_results(rolls: Array) -> void: # Multi-roll behavior
	for i in rolls.size():
		get_node(str(i)).texture = get_texture(rolls[i])

func get_texture(id: String) -> Texture2D: # Turns a result into its sprite
	var character = id.get_slice("_", 0)
	return load("res://sprites/characters/%s/%s.png" % [character, id])

func _input(event: InputEvent) -> void: # Allows you to skip the animation to go straight to the results
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if playing_animation == true:
			playing_animation = false
		else:
			get_tree().change_scene_to_file("res://scenes/rolling.tscn")
