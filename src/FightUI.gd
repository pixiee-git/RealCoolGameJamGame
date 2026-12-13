extends Control
class_name  FightScreen
@onready var Round: round = $".."
@onready var label: Label = $Panel/MarginContainer/VBoxContainer/Label
@onready var ene_spr: TextureRect = $Panel/MarginContainer/VBoxContainer/HBoxContainer2/EneSpr
@onready var ene_health: ProgressBar = $Panel/MarginContainer/VBoxContainer/HBoxContainer3/EneHealth
@onready var plr_health: ProgressBar = $Panel/MarginContainer/VBoxContainer/HBoxContainer3/PlrHealth
@onready var EneName: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer2/Label2
@onready var anim: AnimationPlayer = %Anim
func _ready() -> void:
	ene_health.max_value = Round.EneHp
	plr_health.max_value = Round.PlrMaxHp
	ene_spr.texture = load(Globals.EnemyTable.get(Round.Enemy)[7])
	#EneName.text = Round.Enemy
func _process(_delta: float) -> void:
	if Round.InCooldown == true:
		label.text = "Missed! In cooldown"
	ene_health.value = Round.EneHp
	plr_health.value = Round.PlrHp
		
func AttackFeedback(dmg:float,Crit:bool,_Type:String,IsEnemy:bool):
	if IsEnemy == false:
		if _Type == "neutral":
			if Crit == false:
				label.text = "Did " + str(roundi(dmg)) + " damage" 
			else:
				label.text = "Did " + str(roundi(dmg)) + " critical damage" 
		elif _Type == "heal":
				label.text = "Healed 75HP"
	if IsEnemy == true:
		if _Type == "neutral":
			if Crit == false:
				label.text = "Enemy did " + str(roundi(dmg)) + " damage" 
			else:
				label.text = "Enemy did " + str(roundi(dmg)) + " critical damage" 
		elif _Type == "heal":
				label.text = "Enemy healed 75HP"
		
