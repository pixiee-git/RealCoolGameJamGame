extends Node2D
@onready var plr: Sprite2D = $Plr
@onready var LvlLabel: Label = $PanelContainer/MarginContainer/HBoxContainer/Label
@onready var progress_bar: ProgressBar = $PanelContainer/MarginContainer/HBoxContainer/ProgressBar
@onready var blink: AnimationPlayer = %Blink
@onready var anim: AnimationPlayer = %Anim
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	plr.position = Globals.RoundEndPlrPos
	blink.play("Blink")
	anim.play("enter")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
