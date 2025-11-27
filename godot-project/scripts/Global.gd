extends Node

signal score_changed(new_score: int)
signal health_changed(new_health: int)
signal crystals_changed(new_count: int)

var score: int = 0
var player_health: int = 100
var crystals_collected: int = 0
var current_level: String = "CrystalReef"

func add_score(points: int):
	score += points
	score_changed.emit(score)

func take_damage(damage: int):
	player_health -= damage
	if player_health < 0:
		player_health = 0
	health_changed.emit(player_health)
	
	if player_health <= 0:
		get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")

func heal(amount: int):
	player_health += amount
	if player_health > 100:
		player_health = 100
	health_changed.emit(player_health)

func collect_crystal():
	crystals_collected += 1
	crystals_changed.emit(crystals_collected)
	add_score(10)
	
	if crystals_collected >= 50:
		# Player can now win by reaching the temple
		pass

func reset_game():
	score = 0
	player_health = 100
	crystals_collected = 0
	score_changed.emit(score)
	health_changed.emit(player_health)
	crystals_changed.emit(crystals_collected)