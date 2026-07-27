extends weaponBase

@export var holdTime : float
@export var hitTime : float


var isAttacking : bool = false
var originalPos : Vector2
var _target :Vector2
var currentHeldTime :float
var playerInHitbox :bool
var hitbox : Area2D
var resetSpeed :float = 10

func _ready() -> void:
	originalPos = position
	currentHeldTime = holdTime
	hitbox = $Area2D
	for x in layer:
		hitbox.set_collision_mask_value(x,true)
	super._ready()
	
	
func aim(target:Vector2):
	if not isAttacking:
		_target = target - global_position 
		super.aim(target)
	
	

func fire() ->void:
	
	if not isAttacking and currentCoolDown < 0:
		currentCoolDown = weaponCoolDown
		isAttacking = true
		for x in (hitbox.get_overlapping_bodies()):
			dealDmg(x)
		pass
		var tween : Tween = create_tween()
		tween.tween_property(self, "position", _target, hitTime).from(position)
		tween.tween_interval(holdTime)
		tween.tween_property(self,"position",originalPos,resetTime).from(_target)
		tween.tween_property(self,"isAttacking",false,0)
	pass

func dealDmg(body:Node2D):
	if body.has_method("takeDamage") and isAttacking:
		body.takeDamage(dmg)
	
	
func _physics_process(delta: float) -> void:
	if not isAttacking and currentCoolDown >0:
		currentCoolDown-=delta
	pass
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	dealDmg(body)
	pass # Replace with function body.
