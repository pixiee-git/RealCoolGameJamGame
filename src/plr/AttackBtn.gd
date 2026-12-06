extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	match name:
		"Attack1": print("1")
		"Attack2": print("2")
		"Attack3": print("3")
		"Attack4": print("4")
