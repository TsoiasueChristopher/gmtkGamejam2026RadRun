extends gun
var parent : player
func _ready() -> void:
	parent = get_parent()
	super._ready()
func fire():
	if currentCoolDown < 0:
		parent.shootSound.play()
		super.fire()
	pass
