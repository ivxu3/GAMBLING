extends Node

var rarities : Dictionary = {
	"C": 0,
	"R": 0,
	"E": 0,
	"L": 0,
	"M": 0
}

var characters: Dictionary = { # IDs for every character added to the game for reference in random.gd perhaps
	"hellokitty": 1,
	"cinnamoroll": 2
}

var roll_result : String = ""

var roll_count : int = 1

var last_rolls: Array = []
