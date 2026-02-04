extends Node3D

@onready var anim = $AnimationLibrary_Godot_Standard/AnimationPlayer

var dir : Vector3
enum State {IDLE, CHASING,DEAD }
var state = State.IDLE
func _ready() -> void:
	anim.play("Idle")
	
func _process(delta: float) -> void:
	if state == State.CHASING:
		#dir = player.global_position - global_position:
		dir = dir.normalized()
		global_position += dir * 0.05
		


func _on_area_on_sphare_entered(body: Node3D) -> void:
	print("Enemy detecte player")
	anim.play("Walk")
	dir = body.global_position - global_position;
	dir = dir.normalized()
	
	
	look_at(body.global_position)
	state = State.CHASING


func _on_area_3d_body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int) -> void:
	if state == State.DEAD:
		return
	anim.play("Idle")
	state = State.IDLE
	pass # Replace with function body.


func hit():
	state = state.DEAD
	anim.play("Death01")
	
