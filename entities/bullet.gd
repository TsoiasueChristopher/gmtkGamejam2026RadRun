class_name bullet extends Area2D

var path:Vector2
var dmg : float
var lifeTime: float
var speed : float 

func _ready() -> void:
	pass
func set_atributes(Path :Vector2,Dmg :float,Lifetime:float,Speed:float,Layer:Array[int]) -> void:
	for x in Layer:
		set_collision_mask_value(x,true)
	self.dmg = Dmg
	self.path = Path.normalized()
	self.lifeTime = Lifetime
	self.speed = Speed
	look_at(global_position + path)
	process_mode = Node.PROCESS_MODE_INHERIT
	pass
	
func dealDmg(body: Node) -> void:
	if body.has_method("takeDamage"):
		body.takeDamage(dmg)
	kill()

func kill():
	queue_free()

func _physics_process(delta: float) -> void:
	lifeTime -= delta
	if lifeTime < 0:
		kill()
	else:
		position += path * delta * speed
		

	
func _on_body_entered(body: Node2D) -> void:
	dealDmg(body)
	pass # Replace with function body.
