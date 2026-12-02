extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.visible = true
	$Label.visible = false
	$"Return Button".visible = false
	animation_player.play("temp")
	await $AnimationPlayer.animation_finished
	$Label.text = Global.roll_result
	$Sprite2D.visible = false
	$Label.visible = true
	$"Return Button".visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rolling.tscn")
