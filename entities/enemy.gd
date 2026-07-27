class_name enemy
extends StaticBody2D

@export var speed : int 
@export var weaponCoolDown : float
@export var damage: float
@export var startingTime : float
var wCoolDown : float = weaponCoolDown



var state : iState
var stateSleep :iState
var stateAggro : iState
var stateAttacking: iState
var target : player

var playerInDamage:bool = false
var playerInRange :bool = false
var canAttack : bool = true

var dead = false
var time :float
var hpBar : Label
var sprite : AnimatedSprite2D

func _ready():
	stateSleep = sleepState.new(self)
	stateAggro = aggroState.new(self)
	stateAttacking = attackState.new(self)
	setState(stateSleep)
	
	#set varables
	hpBar = $hp
	time = startingTime
	sprite = $AnimatedSprite2D
	sprite.animation = "default"
	pass
	
func setState(newState:iState):
	self.state = newState
	pass

func _physics_process(delta: float):
	if not dead:
		state.main(delta)
		time -= delta
		hpBar.text = "%.2f" % time
		if time < 0:
			kill()
		
	
func attack():
	sprite.play("Attack")
	
	pass
func dealDmg():
	if playerInDamage:
		target.takeDamage(damage)
func kill():
	$CollisionShape2D.set_deferred("disabled",true)
	hpBar.text = "0.00"
	sprite.play("dead")
	dead = true

func takeDamage(amount: float) -> void:
	time -= amount
	if time < 0:
		kill()

class iState:
	var owner : enemy
	func _init(parent:enemy):
		owner = parent
		pass
	
	func main(delta:float):
		pass
	func aggroEntered(body:Node2D):
		pass
	func weaponEntered(body:Node2D):
		pass
	func weaponLeft(body:Node2D):
		pass
		
	pass
class aggroState extends  iState:
	func main(delta):
		#walk
		var dir = (owner.target.global_position - owner.global_position).normalized()
		owner.look_at(owner.target.global_position)
		owner.move_and_collide(dir * owner.speed * delta)
		if owner.playerInRange:
			owner.setState(owner.stateAttacking)
	func weaponEntered(body:Node2D):
		if body is player:
			owner.playerInRange = true
class attackState extends iState:
	func main(delta):
		if owner.wCoolDown < 0:
			owner.canAttack = true
		else:
			owner.wCoolDown -= delta
			

		if owner.canAttack and owner.playerInRange:
			owner.canAttack = false
			owner.wCoolDown = owner.weaponCoolDown
			owner.attack()

		if owner.canAttack and not owner.playerInRange:
			owner.setState(owner.stateAggro)


	func weaponLeft(body:Node2D):
		if body is player:
			owner.playerInRange = false
		
		
	pass
class sleepState extends iState:
	func aggroEntered(body:Node2D):
		
		if body is player:
			owner.target = body
			owner.setState(owner.stateAggro)	
			




func _on_aggro_range_body_entered(body: Node2D) -> void:
	
	state.aggroEntered(body)



func _on_damage_range_body_entered(body: Node2D) -> void:
	state.weaponEntered(body)


func _on_damage_range_body_exited(body: Node2D) -> void:
	state.weaponLeft(body)


func _on_damage_hitbox_body_entered(body: Node2D) -> void:
	playerInDamage = true


func _on_damage_hitbox_body_exited(body: Node2D) -> void:
	playerInDamage = false


func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "Attack":
		dealDmg()
		sprite.play("default")
		
		pass
	
	pass # Replace with function body.
