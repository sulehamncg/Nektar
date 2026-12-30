extends Control

const MENU_PATH := "res://Scenes/main_menu.tscn"

var done := false

func _ready():
	$VideoStreamPlayer.finished.connect(_go_to_menu)
	$VideoStreamPlayer.play()

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):  # Esc ile geç
		_go_to_menu()

func _go_to_menu():
	if done:
		return
	done = true
	GameManager.score = 0
	SceneTransition.load_scene(load(MENU_PATH))
