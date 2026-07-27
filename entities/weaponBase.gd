class_name weaponBase
extends Node2D

@export var weaponCoolDown : float
@export var  resetTime : float
@export var dmg : float
@export var layer : Array[int]


var isFacingLeft: bool
var currentCoolDown :float



func _ready() -> void:
	currentCoolDown = -1
	isFacingLeft = true

	

func fire() ->void:
	pass
func aim(target:Vector2):
	look_at(target)
	var path = target - global_position
	if path.x < 0 and isFacingLeft:
		scale.y = -scale.y
		isFacingLeft = false
	if path.x > 0 and not isFacingLeft:
		scale.y = -scale.y
		isFacingLeft = true
	
func _physics_process(delta: float) -> void:
	if currentCoolDown > 0:
		currentCoolDown -= delta
