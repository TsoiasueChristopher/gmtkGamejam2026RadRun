extends Control

func _ready() -> void:
	$ColorRect/Panel/play.button_up.connect(stage1)
	$ColorRect/Panel/quit.button_up.connect(get_tree().quit)

func stage1():
	get_tree().change_scene_to_file("res://stage1.tscn")
	
