extends Button
@onready var round: round = $"../../../../../.."



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match name:
		"Attack1": text = Globals.Attack1 + "\n" + Globals.AttackTable.get(Globals.Attack1)[2] + " " + str(Globals.AttackTable.get(Globals.Attack1)[0])
		"Attack2": text = Globals.Attack2 + "\n" + Globals.AttackTable.get(Globals.Attack2)[2] + " " + str(Globals.AttackTable.get(Globals.Attack2)[0])
		"Attack3": text = Globals.Attack3 + "\n" + Globals.AttackTable.get(Globals.Attack3)[2] + " " + str(Globals.AttackTable.get(Globals.Attack3)[0])
		"Attack4": text = Globals.Attack4 + "\n" + Globals.AttackTable.get(Globals.Attack4)[2] + " " + str(Globals.AttackTable.get(Globals.Attack4)[0])



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	match name:
		"Attack1": round.RunAttack(Globals.Attack1)
		"Attack2": round.RunAttack(Globals.Attack2)
		"Attack3": round.RunAttack(Globals.Attack3)
		"Attack4": round.RunAttack(Globals.Attack4)
