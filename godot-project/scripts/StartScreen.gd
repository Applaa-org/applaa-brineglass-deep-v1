extends Control

func _ready():
	$VBoxContainer/StartButton.pressed.connect(_on_start_pressed)
	$VBoxContainer/CloseButton.pressed.connect(_on_close_pressed)
	
	# Set up the theme
	var theme = Theme.new()
	var style_box = StyleBoxFlat.new()
	style_box.bg_color = Color(0.05, 0.1, 0.2, 0.9)
	style_box.corner_radius_top_left = 10
	style_box.corner_radius_top_right = 10
	style_box.corner_radius_bottom_left = 10
	style_box.corner_radius_bottom_right = 10
	
	theme.set_stylebox("panel", "Panel", style_box)
	$Panel.theme = theme

func _on_start_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_close_pressed():
	get_tree().quit()