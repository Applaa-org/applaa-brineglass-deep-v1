extends Node2D

@onready var subcraft = $Subcraft
@onready var ui = $UI
@onready var background = $Background
@onready var crystal_spawners = $CrystalSpawners

func _ready():
	# Set up subcraft in player group
	subcraft.add_to_group("player")
	
	# Connect UI updates
	Global.score_changed.connect(_on_score_changed)
	Global.health_changed.connect(_on_health_changed)
	Global.crystals_changed.connect(_on_crystals_changed)
	
	# Initial UI update
	_on_score_changed(Global.score)
	_on_health_changed(Global.player_health)
	_on_crystals_changed(Global.crystals_collected)
	
	# Spawn initial crystals
	_spawn_crystals()

func _spawn_crystals():
	for spawner in crystal_spawners.get_children():
		var crystal = preload("res://scenes/CrystalShard.tscn").instantiate()
		crystal.global_position = spawner.global_position
		add_child(crystal)

func _on_score_changed(new_score: int):
	$UI/ScoreLabel.text = "Score: %d" % new_score

func _on_health_changed(new_health: int):
	$UI/HealthLabel.text = "Health: %d" % new_health
	
	# Change color based on health
	if new_health <= 30:
		$UI/HealthLabel.modulate = Color.RED
	elif new_health <= 60:
		$UI/HealthLabel.modulate = Color.YELLOW
	else:
		$UI/HealthLabel.modulate = Color.GREEN

func _on_crystals_changed(new_count: int):
	$UI/CrystalLabel.text = "Crystals: %d/50" % new_count