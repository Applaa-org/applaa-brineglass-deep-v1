extends Area2D

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var particles = $Particles

var damage_timer: float = 0.0

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.name == "Subcraft":
		damage_timer = 0.0

func _on_body_exited(body):
	if body.name == "Subcraft":
		damage_timer = -1.0

func _process(delta: float):
	if damage_timer >= 0:
		damage_timer += delta
		if damage_timer >= 1.0:  # Deal damage every second
			var subcraft = get_tree().get_first_node_in_group("player")
			if subcraft:
				subcraft.take_damage(15)
			damage_timer = 0.0