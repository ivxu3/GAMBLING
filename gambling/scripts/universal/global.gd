extends Node

const CHARACTERS = { # Add more characters here
	"hellokitty": "Hello Kitty",
	"cinnamoroll": "Cinnamoroll",
	"keroppi": "Keroppi"
}

var collection : Dictionary = {}

var selected_character : String = "" # The character the reward screen is showing

var selected_rarity : String = "C" # The rarity the reward screen opens on

var roll_result : String = ""

var roll_count : int = 1

var last_rolls: Array = []

func _ready() -> void: # Starts every character's counts at zero
	for id in CHARACTERS:
		collection[id] = {"C": 0, "R": 0, "E": 0, "L": 0, "M": 0}
