extends Node3D

@export var enemy :PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for marker in get_children():
		spawn_marker(marker)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func spawn_marker(m):
	var e = enemy.instantiate()
	add_child(e)
	e.global_position = m.global_position
