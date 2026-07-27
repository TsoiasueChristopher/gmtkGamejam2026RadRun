class_name enemyBase
extends StaticBody2D

@export var speed : int 
@export var startingTime : float
@export var weapon: weaponBase
@export var hitStun : float


var state : iState
var stateSleep :iState
var stateAggro : iState
var stateAttacking: iState
var target : player


var playerInRange :bool = false


var dead = false
var time :float
var hpBar : Label
var sprite : AnimatedSprite2D
var hitStunRem : float

func _ready():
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
		if hitStunRem < 0:
			state.main(delta)
		else:
			hitStunRem -= delta
		time -= delta
		hpBar.text = "%.2f" % time
		if time < 0:
			kill()
		
	
func attack():
	weapon.aim(target.global_position)
	weapon.fire()
	pass

func kill():
	$CollisionShape2D.set_deferred("disabled",true)
	hpBar.text = "0.00"
	sprite.play("dead")
	gameManager.spawnPickup(global_position)
	gameManager.scoreKills -= 1
	weapon.hide()
	dead = true

func takeDamage(amount: float) -> void:
	hitStunRem = hitStun
	time -= amount
	sprite_flash()
	if time < 0:
		kill()
	

class iState:
	var owner : enemyBase
	func _init(parent:enemyBase):
		owner = parent
		pass
	
	func main(delta:float):
		pass
	func aggroEntered(body:Node2D):
		pass
	pass
class aggroState extends  iState:
	func main(delta):
		owner.sprite.play("walk")
		#walk
		var dir : Vector2 = (owner.target.global_position - owner.global_position).normalized()
		if dir.y < 0:
			owner.sprite.flip_h = true	
		else:
			owner.sprite.flip_h = false
		owner.move_and_collide(dir * owner.speed * delta)
		if owner.playerInRange:
			owner.setState(owner.stateAttacking)
func sprite_flash() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(sprite, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.125).from(Color(1.0, 0.0, 0.0, 1.0))
	
class AttackState extends iState:
	func main(delta):
		owner.sprite.play("default")
		


		if owner.playerInRange:
			owner.attack()

		if  not owner.playerInRange:
			owner.setState(owner.stateAggro)



		
		
	pass
class sleepState extends iState:
	func aggroEntered(body:Node2D):
		
		if body is player:
			owner.target = body
			owner.setState(owner.stateAggro)	
			


func _on_animated_sprite_2d_animation_finished() -> void:
	if sprite.animation == "dead":
		queue_free()
	pass # Replace with function body.

func _on_aggro_range_body_entered(body: Node2D) -> void:
	
	state.aggroEntered(body)



func _on_damage_range_body_entered(body: Node2D) -> void:
	if body is player:
		playerInRange = true


func _on_damage_range_body_exited(body: Node2D) -> void:
	if body is player:
		playerInRange = false
