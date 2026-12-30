extends Control

@onready var video = $VideoStreamPlayer
var gecildi = false

func _ready():
	video.finished.connect(sonraki_sahne)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		sonraki_sahne()

func sonraki_sahne():
	if gecildi:
		return
	gecildi = true
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
