extends Control
@onready var Game:Game = $".."


func _on_start_btn_button_down() -> void:
	Game.add_child(Game.Round.instantiate())
	queue_free()
