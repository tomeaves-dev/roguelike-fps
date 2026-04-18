class_name ZGun
extends Node3D


signal on_activate


@export var fire_rate: float = 8.0
@export var muzzle_flash: VFXController
@export var shoot_sound: ZRandomSound
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var model: Node3D = $Model


var offset: Vector3
var fire_timer: float


func setup(in_input_comp: ZInputComponent):
	if in_input_comp:
		in_input_comp.on_look_input.connect(on_look_input)
		in_input_comp.on_shoot_input.connect(on_shoot_input)


func on_look_input(relative: Vector2) -> void:
	offset.x = relative.x * 0.001
	offset.y = -relative.y * 0.001


func on_shoot_input() -> void:
	if fire_timer <= 0.0:
		shoot()
		fire_timer = 1.0 / fire_rate

func shoot() -> void:
	on_activate.emit()
	if muzzle_flash:
		muzzle_flash.play()
	if shoot_sound:
		shoot_sound.play_random()
	
	anim_player.stop()
	anim_player.play("shoot")


func _process(delta: float) -> void:
	fire_timer -= delta
	
	model.position = lerp(
		model.position,
		offset,
		10 * delta
	)
