extends Node2D

@onready var sprite = $Sprite2D

var max_radius: float = 200.0
var expand_speed: float = 300.0

func _ready():
	sprite.scale = Vector2.ZERO

func _process(delta: float):
	sprite.scale.x += expand_speed * delta / 100.0
	sprite.scale.y += expand_speed * delta / 100.0
	
	sprite.modulate.a -= delta * 0.5
	
	if sprite.modulate.a <= 0:
		queue_free()