class_name ZPlayerMovementComponent
extends Node


@export var walk_force_size: float = 60.0
@export var sprint_force_size: float = 80.0
@export var friction_force_size_moving: float = 10.0
@export var friction_force_size_stopped: float = 20.0
@export var jump_velocity: float = 6.5
@export var sensitivity: float = 0.002


var character: ZPlayerCharacter
var input_comp: ZInputComponent
var camera_rig: ZCameraRig


func setup(
	in_character: ZPlayerCharacter,
	in_input_comp: ZInputComponent,
	in_camera_rig: ZCameraRig,
) -> void:
	if in_character and in_input_comp:
		character = in_character
		input_comp = in_input_comp
		camera_rig = in_camera_rig
		
		input_comp.connect("on_look_input", on_look_input)
		input_comp.connect("on_jump_input", on_jump_input)


func on_look_input(motion: Vector2) -> void:
	character.rotate_y(motion.x * sensitivity)
	camera_rig.add_pitch(motion.y * sensitivity)


func on_jump_input() -> void:
	if character.is_on_floor():
		character.velocity.y = jump_velocity


func _physics_process(delta: float) -> void:
	if not character.is_on_floor():
		character.velocity += character.get_gravity() * delta
	
	var dir: Vector3 = Vector3(input_comp.move_input.x, 0, input_comp.move_input.y).normalized()
	var relative_dir: Vector3 = character.transform.basis * dir
	var move_force: Vector3 = relative_dir
	if Input.is_action_pressed("sprint"):
		move_force *= sprint_force_size
	else:
		move_force *= walk_force_size
	
	var friction_force: Vector3 = Vector3.ZERO
	var flat_vel: Vector3 = Vector3(
		character.velocity.x,
		0,
		character.velocity.z
	)
	if input_comp.move_input == Vector2.ZERO:
		friction_force = -flat_vel * friction_force_size_stopped
	else:
		friction_force = -flat_vel * friction_force_size_moving
	
	character.velocity += (move_force + friction_force) * delta
	character.move_and_slide()
