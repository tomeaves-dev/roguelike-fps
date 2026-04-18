class_name ZCameraRig
extends Node3D


@export var max_pitch: float = 85.0
@export var forward_tilt_size: float = 0.004
@export var sideways_tilt_size: float = 0.006

var character: ZPlayerCharacter
var gun: ZGun
var x_rot: float
var x_rot_offset: float


func setup(in_character: ZPlayerCharacter, in_gun: ZGun) -> void:
	character = in_character
	
	if in_gun:
		gun = in_gun
		gun.on_activate.connect(on_gun_activate)


func on_gun_activate() -> void:
	add_pitch(deg_to_rad(2.0))


func add_pitch(delta: float) -> void:
	x_rot = clamp(
		x_rot + delta,
		deg_to_rad(-max_pitch),
		deg_to_rad(max_pitch),
	)


func _physics_process(_delta: float) -> void:
	if character:
		rotation.z = -character.velocity.dot(character.basis.x) * sideways_tilt_size
		x_rot_offset = character.velocity.dot(character.basis.z) * forward_tilt_size
	
	rotation.x = x_rot + x_rot_offset
