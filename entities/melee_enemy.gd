extends enemyBase

func _ready():
	stateSleep = sleepState.new(self)
	stateAggro = aggroState.new(self)
	stateAttacking = AttackState.new(self)
	setState(stateSleep)
	super._ready()
	
