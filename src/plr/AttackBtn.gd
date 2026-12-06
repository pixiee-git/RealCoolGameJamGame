extends Button
@onready var round: round = $"../../../../../.."



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	match name:
		"Attack1": round.RunAttack(Globals.Attack1)
		"Attack2": round.RunAttack(Globals.Attack2)
		"Attack3": round.RunAttack(Globals.Attack3)
		"Attack4": round.RunAttack(Globals.Attack4)
