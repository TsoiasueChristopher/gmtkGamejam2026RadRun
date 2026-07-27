class_name pickup extends Area2D

@export var type :String
@export var lifeTime : float

func kill():
	queue_free()
	
func _ready() -> void:
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y +50,.5).from(position.y)
	tween.tween_property(self,"position:y",position.y ,.5).from(position.y +50)
	
func _physics_process(delta: float) -> void:
	if lifeTime > 0:
		lifeTime -=delta 
	else:
		kill()
	
	
