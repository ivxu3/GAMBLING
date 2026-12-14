extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var playing_animation : bool = false
var timer : float = 3.0

func _ready() -> void: #Determines if you did 1 or 10 rolls then plays an animation
	if Global.last_rolls.size() <= 1:
		single_result(Global.roll_result)
	else:
		multiple_results(Global.last_rolls)

func _process(delta: float) -> void:
	if timer >= 0.0:
		timer -= delta
	
	if playing_animation == true:
		$"Mystery Bag 0".visible = true
		$"Mystery Bag 1".visible = true
		$"Mystery Bag 2".visible = true
		$"Mystery Bag 3".visible = true
		$"Mystery Bag 4".visible = true
		$"Mystery Bag 5".visible = true
		$"Mystery Bag 6".visible = true
		$"Mystery Bag 7".visible = true
		$"Mystery Bag 8".visible = true
		$"Mystery Bag 9".visible = true
		$"Return Button".visible = false
	else:
		$"Mystery Bag 0".visible = false
		$"Mystery Bag 1".visible = false
		$"Mystery Bag 2".visible = false
		$"Mystery Bag 3".visible = false
		$"Mystery Bag 4".visible = false
		$"Mystery Bag 5".visible = false
		$"Mystery Bag 6".visible = false
		$"Mystery Bag 7".visible = false
		$"Mystery Bag 8".visible = false
		$"Mystery Bag 9".visible = false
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
	$"Mystery Bag 1".visible = false
	$"Mystery Bag 2".visible = false
	$"Mystery Bag 3".visible = false
	$"Mystery Bag 4".visible = false
	$"Mystery Bag 5".visible = false
	$"Mystery Bag 6".visible = false
	$"Mystery Bag 7".visible = false
	$"Mystery Bag 8".visible = false
	$"Mystery Bag 9".visible = false
	$"0".scale = Vector2(1, 1)
	$"0".position = Vector2(960, 650)
	$"0".texture = get_texture(roll)
	$"Mystery Bag 0".scale = Vector2(1, 1)
	$"Mystery Bag 0".position = Vector2(960, 650)
	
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
	if not timer >= 0.0:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			if playing_animation == true:
				playing_animation = false
			else:
				get_tree().change_scene_to_file("res://scenes/rolling.tscn")


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")
