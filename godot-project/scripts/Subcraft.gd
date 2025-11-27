extends CharacterBody2D

const SPEED: float = 150.0
const ACCELERATION: float = 500.0
const FRICTION: float = 100.0
const LIGHT_ENERGY_DRAIN: float = 0.5

@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var light_beam = $LightBeam
@onready var sonar_area = $SonarArea
@onready var engine_particles = $EngineParticles

var light_active: bool = true
var sonar_cooldown: float = 0.0
var vibration_level: float = 0.0

func _ready():
	Global.health_changed.connect(_on_health_changed)
	light_beam.energy = 1.0

func _physics_process(delta: float):
	# Handle input
	var input_vector = Vector2.ZERO
	if Input.is_key_pressed(KEY_W):
		input_vector.y -= 1
		vibration_level = min(vibration_level + delta * 2, 1.0)
	if Input.is_key_pressed(KEY_S):
		input_vector.y += 1
		vibration_level = min(vibration_level + delta * 2, 1.0)
	if Input.is_key_pressed(KEY_A):
		input_vector.x -= 1
		vibration_level = min(vibration_level + delta * 2, 1.0)
	if Input.is_key_pressed(KEY_D):
		input_vector.x += 1
		vibration_level = min(vibration_level + delta * 2, 1.0)
	
	# Apply movement
	if input_vector != Vector2.ZERO:
		velocity = velocity.move_toward(input_vector * SPEED, ACCELERATION * delta)
		engine_particles.emitting = true
	else:
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
		engine_particles.emitting = false
	
	# Water resistance
	velocity *= 0.98
	vibration_level = max(vibration_level - delta, 0.0)
	
	move_and_slide()
	
	# Light beam toggle
	if Input.is_action_just_pressed("ui_accept"):
		light_active = !light_active
		light_beam.visible = light_active
	
	# Sonar ping
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and sonar_cooldown <= 0:
		activate_sonar()
		sonar_cooldown = 2.0
	
	if sonar_cooldown > 0:
		sonar_cooldown -= delta
	
	# Light energy drain
	if light_active:
		light_beam.energy = max(light_beam.energy - LIGHT_ENERGY_DRAIN * delta, 0.3)
	else:
		light_beam.energy = min(light_beam.energy + LIGHT_ENERGY_DRAIN * delta * 2, 1.0)

func activate_sonar():
	# Create sonar pulse effect
	var sonar_pulse = preload("res://scenes/SonarPulse.tscn").instantiate()
	sonar_pulse.global_position = global_position
	get_parent().add_child(sonar_pulse)
	
	# Alert nearby creatures that react to vibration
	for body in sonar_area.get_overlapping_bodies():
		if body.has_method("react_to_vibration"):
			body.react_to_vibration(global_position, vibration_level)

func _on_health_changed(new_health: int):
	# Visual feedback for damage
	modulate = Color.RED
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.5)

func take_damage(damage: int):
	Global.take_damage(damage)