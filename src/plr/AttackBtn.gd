extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	match name:
		"Attack1": RunAttack(Globals.Attack1)
		"Attack2": RunAttack(Globals.Attack2)
		"Attack3": RunAttack(Globals.Attack3)
		"Attack4": RunAttack(Globals.Attack4)

func RunAttack(AttName:String):
	var Attack = Globals.AttackTable.get(AttName)
	var AttChance = randi_range(0,100)
	if AttChance <= Attack[1]:
		print("Player used ",AttName,". did ",Attack[0], " damage")
	else:
		print("missed")
