extends Control

@onready var animation_player : AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player : AudioStreamPlayer= $AudioStreamPlayer

func _ready() -> void:
	if Global.roll_results["Mythical"] < 1:
		$HellokittyM.modulate = Color.BLACK
	else:
		$HellokittyM.texture = load("res://sprites/animations/18.png")
		$Label.text = "Mythical
		x %d" % Global.roll_results["Mythical"]
	
	if Global.wfj_rew == false and Global.roll_results["Mythical"] >= 1:
		wfj()
		Global.wfj_rew = true

func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rewards_L.tscn")

func wfj():
	$Animation.visible = true
	animation_player.play("wfj")
	audio_stream_player.play()
	await $AnimationPlayer.animation_finished
	await $AudioStreamPlayer.finished
	$Animation.visible = false
