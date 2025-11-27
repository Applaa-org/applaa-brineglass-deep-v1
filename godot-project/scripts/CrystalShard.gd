extends Area2D

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var glow = $Glow

var collected: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	
	# Floating animation
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(self, "position:y", position.y - 5, 2.0)
	tween.tween_property(self, "position:y", position.y + 5, 2.0)

func _on_body_entered(body):
	if collected:
		return
		
	if body.name == "Subcraft":
		collected = true
		Global.collect_crystal()
		
		# Collection effect
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(2, 2), 0.3)
		tween.tween_property(self, "modulate", Color.TRANSPARENT, 0.3)
		tween.tween_callback(queue_free)