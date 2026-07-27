extends Panel

@export var _player : player

func _ready() -> void:
	$restart.button_up.connect(_player.restart)
	$quit.button_up.connect(get_tree().quit)
	$goToMain.button_up.connect(mainMenu)
	$close.button_up.connect(_player.togglePause)


func mainMenu():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://start.tscn")
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		_player.togglePause()
