extends Control

@onready var play_button = %PlayButton
@onready var quit_button = %QuitButton

var level_menu : CenterContainer

func _ready():
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	for b in [play_button, quit_button]:
		_setup_hover(b)

	# Butonlar yumuşakça belirsin
	for b in [play_button, quit_button]:
		b.modulate.a = 0.0
		create_tween().tween_property(b, "modulate:a", 1.0, 0.6).set_delay(0.2)

# OYNA: level panelini ortada aç
func _on_play_pressed():
	$Buttons.hide()
	level_menu = CenterContainer.new()
	add_child(level_menu)
	level_menu.size = get_viewport_rect().size

	var panel = PanelContainer.new()
	level_menu.add_child(panel)
	var box = VBoxContainer.new()
	box.custom_minimum_size = Vector2(220, 0)
	panel.add_child(box)
	

	for i in GameManager.LEVELS.size():
		var button = Button.new()
		button.text = "Level %d" % (i + 1)
		if i >= GameManager.unlocked:
			button.text += " (Kilitli)"
			button.disabled = true
		button.pressed.connect(_start_level.bind(i))
		box.add_child(button)

	var back = Button.new()
	back.text = "Geri"
	back.pressed.connect(_close_levels)
	box.add_child(back)
	_make_green(box)

func _close_levels():
	level_menu.queue_free()
	$Buttons.show()
	play_button.grab_focus()

func _start_level(i : int):
	GameManager.score = 0
	SceneTransition.load_scene(load(GameManager.LEVELS[i]))

# KAPAT: oyunu kapat
func _on_quit_pressed():
	get_tree().quit()
func _setup_hover(b : Button):
	# Arka planı ve çerçeveyi kaldır
	for style in ["normal", "hover", "pressed", "focus"]:
		b.add_theme_stylebox_override(style, StyleBoxEmpty.new())

	# Üzerine gelince yazı rengi
	b.add_theme_color_override("font_hover_color", Color(0.65, 1.0, 0.45))

	b.mouse_entered.connect(_hover.bind(b, 1.08))
	b.mouse_exited.connect(_hover.bind(b, 1.0))

func _hover(b : Button, amount : float):
	b.pivot_offset = Vector2(0, b.size.y / 2) # soldan büyüsün, hiza bozulmasın
	create_tween().tween_property(b, "scale", Vector2.ONE * amount, 0.12)

func _make_green(box : Container):
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.224, 0.745, 0.004, 0.906)
	style.set_corner_radius_all(4)
	for b in box.get_children():
		b.add_theme_stylebox_override("hover", style)
		b.add_theme_stylebox_override("pressed", style)
		b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
