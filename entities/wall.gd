class_name Door
extends Node2D

	
func open():
	$Sprite2D.visible = false
	$CollisionShape2D.set_deferred("disabled",true) 
	pass
	
func close():
	$Sprite2D.visible = true
	$CollisionShape2D.set_deferred("disabled",false) 
	pass
	
