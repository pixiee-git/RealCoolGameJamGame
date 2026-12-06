extends Node2D
class_name round
@export_file("*.scn") var Fight
var InFight = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_character_body_2d_enemy_encounter() -> void:
	add_child(load(Fight).instantiate())
	var FightScreen:Control = $FightScreen
	FightScreen.position = Vector2(80,72)
	InFight = true


func _on_timer_timeout() -> void:
	print("END")
