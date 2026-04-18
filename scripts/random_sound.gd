class_name ZRandomSound
extends AudioStreamPlayer3D


@export var sounds: Array[AudioStream]


func play_random() -> void:
	if sounds.size() > 0:
		stream = sounds.pick_random()
		super.play(0.0)
