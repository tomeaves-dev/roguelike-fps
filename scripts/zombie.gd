class_name ZZombie
extends CharacterBody3D


@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@export var min_speed: float = 1.0
@export var max_speed: float = 4.0


var speed: float = 0.0
var player: ZPlayerCharacter


func _ready() -> void:
	speed = randf_range(min_speed, max_speed)
	nav_agent.velocity_computed.connect(_on_velocity_computed)


func update_path() -> void:
	if player:
		nav_agent.target_position = player.global_position
	var dir = (nav_agent.get_next_path_position() - global_position).normalized()
	nav_agent.velocity = dir * speed


func _on_velocity_computed(safe_velocity: Vector3) -> void:
	velocity = velocity.move_toward(safe_velocity, 0.25)
	move_and_slide()
