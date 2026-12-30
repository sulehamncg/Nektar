extends Control

const MENU_PATH := "res://Scenes/main_menu.tscn"

@export var target_coins := 41

@onready var score_label = %Score/ScoreLabel
@onready var flower_bar = %FlowerBar
@onready var flower_label = %FlowerLabel

var pause_menu : ColorRect

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS 
	flower_bar.max_value = target_coins
	GameManager.unlock_level(get_tree().current_scene.scene_file_path)
	_build_pause.call_deferred()

func _process(_delta):
	score_label.text = "x %d" % GameManager.score
	flower_bar.value = GameManager.score
	flower_label.text = "%d/%d" % [GameManager.score, target_coins]

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):  # Esc
		_set_paused(not get_tree().paused)

func _build_pause():
	var screen = get_viewport_rect().size

	# Sağ üstteki durdurma butonu
	var button = %PauseButton
	button.focus_mode = Control.FOCUS_NONE
	button.pressed.connect(_set_paused.bind(true))

	# Karartılmış arka plan
	pause_menu = ColorRect.new()
	pause_menu.color = Color(0, 0, 0, 0.6)
	add_child(pause_menu)
	pause_menu.global_position = Vector2.ZERO
	pause_menu.size = screen
	pause_menu.hide()

	var center = CenterContainer.new()
	pause_menu.add_child(center)
	center.size = screen
	var box = VBoxContainer.new()
	box.custom_minimum_size = Vector2(220, 0)
	center.add_child(box)

	var resume = Button.new()
	resume.text = "Devam Et"
	resume.pressed.connect(_set_paused.bind(false))
	box.add_child(resume)

	var menu = Button.new()
	menu.text = "Ana Menü"
	menu.pressed.connect(_go_to_menu)
	box.add_child(menu)
	_make_green(box)

func _set_paused(value : bool):
	get_tree().paused = value
	pause_menu.visible = value

func _go_to_menu():
	get_tree().paused = false
	SceneTransition.load_scene(load("res://Scenes/main_menu.tscn"))
func _make_green(box : Container):
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.224, 0.745, 0.004, 0.906)
	style.set_corner_radius_all(4)
	for b in box.get_children():
		b.add_theme_stylebox_override("hover", style)
		b.add_theme_stylebox_override("pressed", style)
		b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
