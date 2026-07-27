class_name gun extends weaponBase



@export var recoil : float
@export var bulScale : float
@export var speed : float

@export var lifeTime: float 
@export var bullet : PackedScene

#layer should be 1 to hit plater and 2 to hit enemys


var originalPos : Vector2
var markDir : Marker2D
var markOri : Marker2D


func _ready() -> void:
	markDir = $Marker2D
	markOri = $Marker2D2
	originalPos = position
	super._ready()

	pass
func createBullet():
	var bul: bullet = bullet.instantiate()
	get_tree().current_scene.add_child(bul)
	bul.global_position = markDir.global_position
	bul.scale = scale * bulScale
	var path = markDir.global_position - markOri.global_position
	bul.set_atributes(path,dmg,lifeTime,speed,layer)
	pass
	

	
func fire():
	if currentCoolDown < 0:
		currentCoolDown = weaponCoolDown
		createBullet()
		var knockBack = recoil * Vector2(-1,0)
		knockBack =  knockBack.rotated(global_rotation)
		position += knockBack
		var tween : Tween = create_tween()
		tween.tween_property(self, "position", originalPos, resetTime).from(position)

		
	
func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	
	
	
	
