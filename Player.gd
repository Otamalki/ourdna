extends CharacterBody3D


const SPEED = 30
var SprintSpeed = 1


# Get the gravity from the project settings to be synced with RigidDynamicBody nodes.
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
@onready var neck := $neck
@onready var cam := $neck/Camera3D

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			neck.rotate_y(-event.relative.x * 0.01)
			cam.rotate_x(-event.relative.y * 0.01)
			cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-30), deg_to_rad(40))
# cam, if "ui_cancel" (esc) is pressed it cancels cam controls
# overall idk how most of them work i ripped em off from Bramwell from yt

	if Input.is_action_just_pressed("msprint"):
		SprintSpeed = 3
# if "msprint" is pressed it multiplies 3 speed
	if Input.is_action_just_released("msprint"):
		SprintSpeed = 1
# if "msprint" is released it stops sprinting
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("LMove", "RMove", "FMove", "BMove")
	var direction = (neck.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var ActualSpeed = SPEED * SprintSpeed
	# "ActualSpeed" اسم على مسمى it adds the variable "SprintSpeed" to the "SPEEsD" when "MSprint" 
	if direction:
		velocity.x = direction.x * ActualSpeed
		velocity.z = direction.z * ActualSpeed
	else:
		velocity.x = move_toward(velocity.x, 0, ActualSpeed)
		velocity.z = move_toward(velocity.z, 0, ActualSpeed)

	move_and_slide()
