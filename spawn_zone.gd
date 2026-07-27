extends Area2D

var rect : Rect2
@export var spawnInterval :float
@export var enemys : Array[PackedScene]
@export var _player : player

var spawnIntRem :float = -1

func _ready() -> void: 
	rect = $CollisionShape2D.shape.get_rect()


func getRandomLocation() -> Vector2:

	var x = randi_range(rect.position.x, rect.position.x+rect.size.x)
	var y = randi_range(rect.position.y, rect.position.y+rect.size.y)
	var rand_point = $CollisionShape2D.global_position + Vector2(x,y)
	return rand_point
	
func spawn(type:int):
	var point : Vector2
	while true:
		point = getRandomLocation()
		if point.distance_to(_player.global_position) > 400:
			break
		 
		
	
	var _enemy: enemyBase = enemys[type].instantiate()
	get_tree().current_scene.add_child(_enemy)
	_enemy.global_position = point
	#bul.set_atributes(path,dmg,lifeTime,speed,layer)
	
	pass

func _process(delta: float) -> void:
	if spawnIntRem < 0:
		spawnInterval -= spawnInterval * .05
		spawnInterval = max(.2,spawnInterval)
		spawnIntRem = spawnInterval
		spawn(0)
		spawn(1)
	else:
		spawnIntRem -= delta
