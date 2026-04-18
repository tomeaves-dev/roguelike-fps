class_name ZZombieManager
extends Node3D


const MAP_WIDTH: float = 24.0


@export var player: ZPlayerCharacter
@export var zombie_scene: PackedScene


var index: int = 0
var zombies: Array[ZZombie]


func _ready() -> void:
	for i in range(10):
		_spawn_zombie()


func _process(_delta: float) -> void:
	if zombies.is_empty():
		return
	
	if index >= zombies.size():
		index = 0
	
	zombies[index].update_path()
	index += 1


func _spawn_zombie() -> void:
	if not zombie_scene:
		return
	var zombie: ZZombie = zombie_scene.instantiate()
	zombie.global_position = _calc_spawn_pos()
	zombie.player = player
	add_child(zombie)
	zombies.push_front(zombie)


func _calc_spawn_pos() -> Vector3:
	var pos: Vector3
	
	if randi() % 2 == 0:
		pos.z = randf_range(-MAP_WIDTH, MAP_WIDTH)
		if randi() % 2 == 0:
			pos.x = MAP_WIDTH
		else:
			pos.x = -MAP_WIDTH
	else:
		pos.x = randf_range(-MAP_WIDTH, MAP_WIDTH)
		if randi() % 2 == 0:
			pos.z = MAP_WIDTH
		else:
			pos.z = -MAP_WIDTH
	
	return pos
