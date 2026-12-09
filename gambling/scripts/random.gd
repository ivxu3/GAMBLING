extends Node2D

var rarities : Dictionary = { # Assigns a rarity tier a number. A higher number means it is more common
	"C": 1410,
	"R": 470,
	"E": 102,
	"L": 12,
	"M": 6
}
var rng := RandomNumberGenerator.new() # Initializes RNG instance

func _ready() -> void:
	rng.randomize() # Generates a randomized seed based on your OS time to keep results unpredictable
	Global.last_rolls.clear()

	for i in Global.roll_count: # Picks a character with equal odds, then a rarity
		var character = Global.collection.keys()[rng.randi_range(0, Global.collection.size() - 1)]
		var rarity = get_rarity()
		Global.last_rolls.append(character + "_" + rarity)
		Global.collection[character][rarity] += 1

	Global.roll_result = Global.last_rolls[-1]
	Global.roll_count = 1
	await get_tree().process_frame
	get_tree().change_scene_to_file("res://scenes/results.tscn")

func get_rarity():
	var weighted_sum = 0
	
	for n in rarities: # Makes a variable to store the sum of the weights of all rarities
		weighted_sum += rarities[n]

	var roll = rng.randi_range(1, weighted_sum) # Generates a random number from 0 to the maximum weight

	for n in rarities: # Subtracts the random number if it is above the weight of the rarity and moves onto the next rarity in the dictionary
		if roll <= rarities[n]:
			return n
		roll -= rarities[n]

	return "C" # Fallback if get_rarity() for some reason fails
