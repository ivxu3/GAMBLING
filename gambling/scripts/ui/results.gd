extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var playing_animation : bool = false

var rarity_textures = { # Preloads textures for the sprites to use to display the results of your rolling.
	"C": preload("res://sprites/characters/hellokitty/hellokitty_C.png"),
	"R": preload("res://sprites/characters/hellokitty/hellokitty_R.png"),
	"E": preload("res://sprites/characters/hellokitty/hellokitty_E.png"),
	"L": preload("res://sprites/characters/hellokitty/hellokitty_L.png"),
	"M": preload("res://sprites/characters/hellokitty/hellokitty_M.png")
} # This needs a MASSIVE rework to support Cinnamoroll and future characters
# perhaps get variables from random.gd results and somehow use them to load whatever png it needs to load
func _ready() -> void: #Determines if you did 1 or 10 rolls then plays an animation.
	playing_animation = true
	if Global.last_rolls.size() <= 1:
		single_result(Global.roll_result)
	else:
		multiple_results(Global.last_rolls)
	
	$Animation.visible = true
	animation_player.play("temp")
	await $AnimationPlayer.animation_finished
	playing_animation = false
	$Animation.visible = false

func single_result(roll): # Single roll behavior.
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
	$"0".position = Vector2(960, 540)
	$"0".texture = rarity_textures[roll]

func multiple_results(rolls: Array) -> void: # Multi-roll behavior.
	$"0".texture = rarity_textures[rolls[0]]
	$"1".texture = rarity_textures[rolls[1]]
	$"2".texture = rarity_textures[rolls[2]]
	$"3".texture = rarity_textures[rolls[3]]
	$"4".texture = rarity_textures[rolls[4]]
	$"5".texture = rarity_textures[rolls[5]]
	$"6".texture = rarity_textures[rolls[6]]
	$"7".texture = rarity_textures[rolls[7]]
	$"8".texture = rarity_textures[rolls[8]]
	$"9".texture = rarity_textures[rolls[9]]

func _input(event: InputEvent) -> void: # Allows you to skip the animation to go straight to the results.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if playing_animation == true:
			$Animation.visible = false
			playing_animation = false
		else:
			get_tree().change_scene_to_file("res://scenes/rolling.tscn")
