extends Control
@onready var Game:Game = $".."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("default")
func _on_start_btn_button_down() -> void:
	Game.add_child(Game.Round.instantiate())
	queue_free()
