class_name game_manager
extends Node

@export var powerUps : Array[PackedScene]
var scoreTime: float = 0
var scoreKills: int = 0

func spawnPickup(location : Vector2):
	var num = randf()
	if num < .5:
		var _powerup = powerUps.pick_random()
		var _pickup: pickup = _powerup.instantiate()
		get_tree().current_scene.call_deferred("add_child",_pickup)
		_pickup.global_position = location
	
	pass
	
