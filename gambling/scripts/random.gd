extends Node2D

# Assigns a rarity tier a number. A higher number means it is more common.
var rarities = {"Common": 1410,
				"Rare": 470,
				"Epic": 102,
				"Legendary": 12,
				"Mythical": 6}

# Initializes RNG instance
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rarity = get_rarity()
	Global.roll_result = rarity
	Global.roll_results[rarity] += 1
	get_tree().change_scene_to_file("res://scenes/results.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func get_rarity():
# Generates a randomized seed based on your OS time - Keeps results unpredictable
	rng.randomize()
	
	var weighted_sum = 0
	
	for n in rarities:
# Makes a variable to store the sum of the weights of all rarities
		weighted_sum += rarities[n]

# Generates a random number from 0 to the maximum weight
	var item = rng.randi_range(1, weighted_sum)

# Subtracts the random number if it is above the weight of the rarity and moves onto the next rarity in the dictionary
	for n in rarities:
		if item <= rarities[n]:
			return n
		item -= rarities[n]
