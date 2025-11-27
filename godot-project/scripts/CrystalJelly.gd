extends CharacterBody2D

const SPEED: float = 50.0
const DETECTION_RANGE: float = 150.0

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var light_detector = $LightDetector

var health: int = 30
var target_position: Vector2
var wandering: bool = true
var flee_from_light: bool = false

func _ready():
	# Start wandering
	_choose_new_wander_target()

func _physics_process(delta: float):
	# Check for light
	var light_detected = false
	var subcraft = get_tree().get_first_node_in_group("player")
	if subcraft and subcraft.has_node("LightBeam"):
		var light_beam = subcraft.get_node("LightBeam")
		if light_beam.visible:
			var distance = global_position.distance_to(subcraft.global_position)
			if distance < DETECTION_RANGE:
				light_detected = true
				flee_from_light = true
	
	if light_detected and subcraft:
		# Flee from light
		var flee_direction = (global_position - subcraft.global_position).normalized()
		velocity = flee_direction * SPEED * 1.5
		wandering = false
	elif wandering:
		# Wander randomly
		if global_position.distance_to(target_position) < 20:
			_choose_new_wander_target()
		var direction = (target_position - global_position).normalized()
		velocity = direction * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED * delta)
		if velocity.length() < 10:
			wandering = true
			_choose_new_wander_target()
	
	move_and_slide()

func _choose_new_wander_target():
	var random_angle = randf() * TAU
	var random_distance = randf() * 100 + 50
	target_position = global_position + Vector2.from_angle(random_angle) * random_distance

func react_to_vibration(source_position: Vector2, intensity: float):
	var distance = global_position.distance_to(source_position)
	if distance < 100:
		# Startle and flee
		wandering = false
		var flee_direction = (global_position - source_position).normalized()
		velocity = flee_direction * SPEED * 2

func take_damage(damage: int):
	health -= damage
	if health <= 0:
		Global.add_score(20)
		# Death effect
		var tween = create_tween()
		tween.tween_property(self, "modulate", Color.TRANSPARENT, 0.5)
		tween.tween_callback(queue_free)