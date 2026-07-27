extends enemyBase

var move1CoolDown : float


func _ready():
	stateSleep = sleepState.new(self)
	stateAggro = aggroState.new(self)
	stateAttacking = AttackState.new(self)
	setState(stateSleep)
	super._ready()


class aggroState extends iState:
	
	
	
	pass
