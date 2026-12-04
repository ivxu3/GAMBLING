extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player : AudioStreamPlayer = $AudioStreamPlayer

var playing_animation : bool = false
var wfj_c : bool = false

var rarity_textures = { # Preloads textures for the sprites to use to display the results of your rolling.
	"Common": preload("res://sprites/characters/hellokitty_C.png"),
	"Rare": preload("res://sprites/characters/hellokitty_R.png"),
	"Epic": preload("res://sprites/characters/hellokitty_E.png"),
	"Legendary": preload("res://sprites/characters/hellokitty_L.png"),
	"Mythical": preload("res://sprites/animations/18.png")
}

func _ready() -> void: #Determines if you did a 1 or 10 roll then plays an animation.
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

func _process(_delta: float) -> void: # Don't worry about this ;)
	if Global.wfj_res == false and playing_animation == false and "Mythical" in Global.last_rolls:
		wfj()
		Global.wfj_res = true

func single_result(roll): # Single roll behavior.
	$"Roll Result 2".visible = false
	$"Roll Result 3".visible = false
	$"Roll Result 4".visible = false
	$"Roll Result 5".visible = false
	$"Roll Result 6".visible = false
	$"Roll Result 7".visible = false
	$"Roll Result 8".visible = false
	$"Roll Result 9".visible = false
	$"Roll Result 10".visible = false
	$"Roll Result 1".scale = Vector2(1, 1)
	$"Roll Result 1".position = Vector2(960, 540)
	$"Roll Result 1".texture = rarity_textures[roll]

func multiple_results(rolls: Array) -> void: # Multi-roll behavior.
	$"Roll Result 1".texture = rarity_textures[rolls[0]]
	$"Roll Result 2".texture = rarity_textures[rolls[1]]
	$"Roll Result 3".texture = rarity_textures[rolls[2]]
	$"Roll Result 4".texture = rarity_textures[rolls[3]]
	$"Roll Result 5".texture = rarity_textures[rolls[4]]
	$"Roll Result 6".texture = rarity_textures[rolls[5]]
	$"Roll Result 7".texture = rarity_textures[rolls[6]]
	$"Roll Result 8".texture = rarity_textures[rolls[7]]
	$"Roll Result 9".texture = rarity_textures[rolls[8]]
	$"Roll Result 10".texture = rarity_textures[rolls[9]]

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")

func _input(event: InputEvent) -> void: # Allows you to skip the animation to go straight to the results.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and wfj_c == false:
		if playing_animation == true:
			$Animation.visible = false
			playing_animation = false
		else:
			get_tree().change_scene_to_file("res://scenes/rolling.tscn")

func wfj(): # Don't worry about this either ;)
	wfj_c = true
	$Animation.visible = true
	animation_player.play("wfj")
	audio_stream_player.play()
	await $AnimationPlayer.animation_finished
	await $AudioStreamPlayer.finished
	$Animation.visible = false
	wfj_c = false
