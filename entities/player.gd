class_name player
extends CharacterBody2D



@export var sprite : AnimatedSprite2D
@export var StartingTime:float 
@export var SPEED: float = 5.0
@export var weapon: weaponBase


var dead = false
var isFaceLeft = true
var time
var pauseMenuShow = false
var shootSound : AudioStreamPlayer
var hitSound : AudioStreamPlayer

func absorbPIckUp(item:pickup) -> void:
	if item.type == "timeAdd":
		time += 5
		popUpInfo("+ 5 sec")
		item.kill()
		pass
	if item.type == "gunSpeed":
		weapon.weaponCoolDown -= weapon.weaponCoolDown * .15
		popUpInfo("+ 15% gun speed")
		item.kill()
		
		
	pass
func popUpInfo(text : String):
	var newWindow: Label = $buffPopUp.duplicate()
	add_child(newWindow)
	newWindow.text = text
	newWindow.show()
	var tween : Tween = create_tween()
	tween.tween_property(newWindow, "position:y", newWindow.position.y - 100, 1).from(newWindow.position.y)
	tween.parallel().tween_property(newWindow,"self_modulate:a",0,1).from_current()
	tween.tween_callback(newWindow.queue_free)
	pass


func _ready() :
	$Camera2D/userInterface/deathScreen/Button.button_up.connect(restart)
	shootSound = $AudioStreamPlayer
	hitSound = $hitSound

	time = StartingTime
	sprite.play("default")
	
	pass
func _input(event):
	if dead:
		return		
	pass

func restart():
	time = StartingTime
	get_tree().paused = false
	gameManager.scoreKills = 0
	gameManager.scoreTime = 0
	get_tree().reload_current_scene()
func togglePause():
		if pauseMenuShow:
			$Camera2D/userInterface/pauseMenu.hide()
			get_tree().paused = false
			pauseMenuShow = false
		else:
			$Camera2D/userInterface/pauseMenu.show()
			get_tree().paused = true
			pauseMenuShow = true
	
	
func _process(delta: float) :
		
	if Input.is_action_just_pressed("restart"):
		restart()
	if dead:
		return
	# living vs dead code blocks
	if Input.is_action_pressed("shoot"):
		shoot()	
	pass
func shoot():
	weapon.fire()
	#animated_sprite_2d.play("shoot")
	#shoot_sound.play()
	#if ray_cast_3d.is_colliding() and ray_cast_3d.get_collider().has_method("kill"):
	#	ray_cast_3d.get_collider().kill()
			
func kill():
	$death.play()
	dead = true
	$Camera2D/userInterface/deathScreen/killCount.text = "Survivors: " + str(gameManager.scoreKills)
	$Camera2D/userInterface/deathScreen/timeCount.text = "Time Survived: " + "%.2f" % gameManager.scoreTime
	$Camera2D/userInterface/deathScreen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
func takeDamage(amount : float):
	hitSound.play(.3)
	time -= amount
	sprite_flash()

func sprite_flash() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(sprite, "self_modulate", Color(1.0, 1.0, 1.0, 1.0), 0.125).from(Color(1.0, 0.0, 0.0, 1.0))
	
func _physics_process(delta):
	
	if dead:
		return
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	var input_dir = Input.get_vector("move_left","move_right","move_up","move_down")
	var direction = Vector2(input_dir.x,input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.y = direction.y * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	move_and_slide()
	if velocity.length() > 1:
		sprite.play("walk")
	else:
		sprite.play("default")
	weapon.aim(get_global_mouse_position())
	time -= delta
	gameManager.scoreTime += delta
	$Camera2D/userInterface/time.text = "%.2f" % time
	if time < 0:
		kill()
	
	pass
	



func _on_pickup_rad_area_entered(area: Area2D) -> void:
	if area is pickup:
		absorbPIckUp(area)
		
	pass # Replace with function body.
