extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var timer : float = 2.0

const BAG_SIZE = Vector2(340, 520) # Size of the closed bag in mystery bag1.png

func _ready() -> void: #Determines if you did 1 or 10 rolls then plays an animation
	if Global.last_rolls.size() <= 1:
		single_result(Global.roll_result)
	else:
		multiple_results(Global.last_rolls)

func _process(delta: float) -> void:
	if timer >= 0.0:
		timer -= delta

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
	
	grow_from_bag($"0")
	$"Return Button".visible = false
	animation_player.play("bag opening")
	await animation_player.animation_finished
	$"Return Button".visible = true

func multiple_results(rolls: Array) -> void: # Multi-roll behavior
	for i in rolls.size():
		get_node(str(i)).texture = get_texture(rolls[i])
	
	for i in rolls.size():
		grow_from_bag(get_node(str(i)))
	
	$"Return Button".visible = false
	animation_player.play("bag opening")
	await animation_player.animation_finished
	$"Return Button".visible = true

func grow_from_bag(sprite: Sprite2D) -> void: # Shrinks a sprite that is bigger than the bag, then grows it back as the bag opens
	var size = sprite.texture.get_size()
	var fit = min(1.0, BAG_SIZE.x / size.x, BAG_SIZE.y / size.y)
	if fit < 1.0:
		var final_scale = sprite.scale
		sprite.scale = final_scale * fit
		create_tween().tween_property(sprite, "scale", final_scale, 0.6).set_delay(0.375).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

func get_texture(id: String) -> Texture2D: # Turns a result into its sprite
	var character = id.get_slice("_", 0)
	return load("res://sprites/characters/%s/%s.png" % [character, id])

func _input(event: InputEvent) -> void: # Clicking a character opens its page, clicking empty space goes back to rolling
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var clicked = get_clicked_roll(event)
		if clicked != -1: # Character clicks ignore the timer
			var id : String = Global.last_rolls[clicked] # For example "keroppi_E"
			Global.selected_character = id.get_slice("_", 0)
			Global.selected_rarity = id.get_slice("_", 1)
			get_tree().change_scene_to_file("res://scenes/rewards/reward_view.tscn")
		elif not timer >= 0.0: # Empty space still waits for the timer
			get_tree().change_scene_to_file("res://scenes/rolling.tscn")

func get_clicked_roll(event: InputEventMouseButton) -> int: # Returns which result was clicked, or -1 for empty space
	for i in Global.last_rolls.size():
		var sprite : Sprite2D = get_node(str(i))
		if sprite.visible and not get_node("Mystery Bag %d" % i).visible and sprite.is_pixel_opaque(sprite.make_input_local(event).position):
			return i
	return -1


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")
