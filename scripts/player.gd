extends CharacterBody3D

@export var normal_speed: float = 10.0
@export var run_speed: float = 25.0
@export var crouch_speed: float = 3.0
@export var acceleration: float = 5.0
@export var gravity: float = 9.8
@export var jump_power: float = 5.0
@export var mouse_sensitivity: float = 0.3

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var energy_bar: ProgressBar = $HUD/EnergyBar
@onready var inventory: HBoxContainer = $HUD/Inventory

var camera_x_rotation: float = 0.0
var is_running := false
var run_pressed := false
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		head.rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))

		var x_delta = event.relative.y * mouse_sensitivity
		camera_x_rotation = clamp(camera_x_rotation + x_delta, -90.0, 90.0)
		camera.rotation_degrees.x = -camera_x_rotation
		

func _physics_process(delta):
	var movement_vector = Vector3.ZERO

	if Input.is_action_pressed("movement_forward"):
		movement_vector -= head.basis.z
	if Input.is_action_pressed("movement_backward"):
		movement_vector += head.basis.z
	if Input.is_action_pressed("movement_left"):
		movement_vector -= head.basis.x
	if Input.is_action_pressed("movement_right"):
		movement_vector += head.basis.x

	movement_vector = movement_vector.normalized()
	
	var speed = normal_speed
	head.position.y = 0.0
	is_running = false
	if Input.is_action_just_pressed("run") and energy_bar.value > 0:
		run_pressed = true
	if Input.is_action_pressed("run") and run_pressed:
		if energy_bar.value > 0:
			speed = run_speed
			is_running = true
		else:
			run_pressed = false
	elif Input.is_action_pressed("crouch"):
		speed = crouch_speed
		head.position.y = -0.5
	print(speed)
	velocity.x = lerp(velocity.x, movement_vector.x * speed, acceleration * delta)
	velocity.z = lerp(velocity.z, movement_vector.z * speed, acceleration * delta)

	# Apply gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Jumping
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_power

	move_and_slide()
	
func _process(delta: float) -> void:
	_handle_energy(delta)
func _handle_energy(delta) -> void:
	if is_running:
		energy_bar.value -= 20.0 * delta
	else:
		energy_bar.value += 10 * delta
	
