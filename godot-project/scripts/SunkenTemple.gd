extends Area2D

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var glow = $Glow

func _ready():
	body_entered.connect(_on_body_entered)
	
	# Pulsing glow effect
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(glow, "modulate:a", 0.5, 2.0)
	tween.tween_property(glow, "modulate:a", 1.0, 2.0)

func _on_body_entered(body):
	if body.name == "Subcraft":
		if Global.crystals_collected >= 50:
			# Victory!
			Global.add_score(100)  # Temple bonus
			get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")
		else:
			# Not enough crystals
			print("Need 50 crystals to enter the temple!")