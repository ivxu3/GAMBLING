extends Node2D

var rarities = {"Common": 1410, # Assigns a rarity tier a number. A higher number means it is more common.
				"Rare": 470,
				"Epic": 102,
				"Legendary": 12,
				"Mythical": 6}

# Initializes RNG instance
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize() # Generates a randomized seed based on your OS time to keep results unpredictable.
	Global.last_rolls.clear()

	for i in Global.roll_count:
		var rarity = get_rarity()
		Global.last_rolls.append(rarity)
		Global.roll_results[rarity] += 1

	Global.roll_result = Global.last_rolls[-1]
	Global.roll_count = 1
	get_tree().change_scene_to_file("res://scenes/results.tscn")

func get_rarity():
	var weighted_sum = 0
	
	for n in rarities: # Makes a variable to store the sum of the weights of all rarities.
		weighted_sum += rarities[n]

	var item = rng.randi_range(1, weighted_sum) # Generates a random number from 0 to the maximum weight.

	for n in rarities: # Subtracts the random number if it is above the weight of the rarity and moves onto the next rarity in the dictionary.
		if item <= rarities[n]:
			return n
		item -= rarities[n]

	return "Common" # Fallback if get_rarity() for some reason fails.
