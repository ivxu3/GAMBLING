extends Sprite2D

var yoked := preload("res://sprites/characters/hellokitty/hellokitty_M.png")

func _process(_delta: float) -> void:
	if texture == yoked:
		offset.y = -110
	else:
		offset.y = 0
