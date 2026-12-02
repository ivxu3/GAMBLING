extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Animation.visible = true
	$"Return Button".visible = false
	$"Roll Result".visible = false
	$Label.visible = false
	animation_player.play("temp")
	await $AnimationPlayer.animation_finished
	$Label.text = Global.roll_result
	if Global.roll_result == "Common":
		$"Roll Result".texture = load("res://sprites/hellokitty_C.png")
	elif Global.roll_result == "Rare":
		$"Roll Result".texture = load("res://sprites/hellokitty_R.png")
	elif Global.roll_result == "Epic":
		$"Roll Result".texture = load("res://sprites/hellokitty_E.png")
	elif Global.roll_result == "Legendary":
		$"Roll Result".texture = load("res://sprites/hellokitty_L.png")
	$Label.visible = true
	$"Return Button".visible = true
	$"Roll Result".visible = true
	$Animation.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")
