extends Control
@onready var Round: round = $".."
@onready var label: Label = $Panel/MarginContainer/VBoxContainer/Label
@onready var ene_health: ProgressBar = $Panel/MarginContainer/VBoxContainer/HBoxContainer3/EneHealth
@onready var plr_health: ProgressBar = $Panel/MarginContainer/VBoxContainer/HBoxContainer3/PlrHealth
func _ready() -> void:
	ene_health.max_value = Round.EneHp

func _process(_delta: float) -> void:
	if Round.InCooldown == true:
		label.text = "Missed! In cooldown"
	ene_health.value = Round.EneHp
	ene_health.value = Round.EneHp
		
func AttackFeedback(dmg:float,Crit:bool,Type:String):
	if Crit == false:
		label.text = "did " + str(roundi(dmg)) + " damage" 
	else:
		label.text = "did " + str(roundi(dmg)) + " critical damage" 
