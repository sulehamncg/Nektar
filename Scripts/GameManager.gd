# This script is an autoload, that can be accessed from any other script!

extends Node2D

var score : int = 0

# Adds 1 to score variable
func add_score():
	score += 1

# Loads next level
func load_next_level(next_scene : PackedScene):
	get_tree().change_scene_to_packed(next_scene)

const LEVELS := [
	"res://Scenes/Levels/Level_01.tscn",
	"res://Scenes/Levels/Level_02.tscn",
	"res://Scenes/Levels/Level_03.tscn",
]
var unlocked := 1

func _ready():
	var save = ConfigFile.new()
	if save.load("user://save.cfg") == OK:
		unlocked = save.get_value("game", "unlocked", 1)

func unlock_level(path : String):
	var number = LEVELS.find(path) + 1
	if number > unlocked:
		unlocked = number
		var save = ConfigFile.new()
		save.set_value("game", "unlocked", unlocked)
		save.save("user://save.cfg")
