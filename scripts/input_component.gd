class_name ZInputComponent
extends Node


signal on_look_input(motion: Vector2)
signal on_jump_input
signal on_shoot_input


var move_input: Vector2


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var mouse_motion_event: InputEventMouseMotion = event
		var mouse_motion = -mouse_motion_event.relative
		on_look_input.emit(mouse_motion)


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key: InputEventKey = event
		if key.pressed and not key.echo:
			if key.keycode == KEY_SPACE:
				on_jump_input.emit()
			elif key.keycode == KEY_ESCAPE:
				get_tree().quit()


func _process(_delta: float) -> void:
	move_input = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	if Input.is_action_pressed("shoot"):
		on_shoot_input.emit()
