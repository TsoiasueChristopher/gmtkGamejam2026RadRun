class_name ranged_enemy
extends enemyBase

func _ready():
	stateSleep = sleepState.new(self)
	stateAggro = aggroState.new(self)
	stateAttacking = AttackState.new(self)
	setState(stateSleep)
	super._ready()
	


func _on_aggro_range_body_entered(body: Node2D) -> void:
	
	state.aggroEntered(body)



func _on_damage_range_body_entered(body: Node2D) -> void:
	if body is player:
		playerInRange = true


func _on_damage_range_body_exited(body: Node2D) -> void:
	if body is player:
		playerInRange = false
