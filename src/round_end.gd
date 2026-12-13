extends Node2D
@onready var plr: Sprite2D = $Plr
@onready var LvlLabel: Label = $PanelContainer/MarginContainer/HBoxContainer/Label
@onready var progress_bar: ProgressBar = $PanelContainer/MarginContainer/HBoxContainer/ProgressBar
@onready var blink: AnimationPlayer = %Blink
@onready var anim: AnimationPlayer = %Anim
@onready var label: Label = $Panel/MarginContainer/VBoxContainer/Label
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	plr.position = Globals.RoundEndPlrPos
	blink.play("Blink")
	anim.play("enter")
	label.text = "Level reached: " + str(Globals.RoundEndLvl)
	audio_stream_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_attack_1_button_down() -> void:
	Globals.game.CreateTitle()
	queue_free()
