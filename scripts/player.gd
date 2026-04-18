class_name ZPlayerCharacter
extends CharacterBody3D


@onready var input_comp: ZInputComponent = $InputComponent
@onready var move_comp: ZPlayerMovementComponent = $PlayerMovementComponent
@onready var camera_rig: ZCameraRig = $CameraRig
@onready var gun: ZGun = $CameraRig/Gun


func _ready() -> void:
	move_comp.setup(self, input_comp, camera_rig)
	camera_rig.setup(self, gun)
	gun.setup(input_comp)
