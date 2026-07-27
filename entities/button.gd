extends Area2D
@export var connectedDoor : Door




func _on_body_entered(body: Node2D) -> void:
	if body is player:
		connectedDoor.open()
	pass # Replace with function body.
