extends Node2D
class_name round
@export_file("*.scn") var Fight
var InFight = false
var EneHp = 100
var InCooldown = false
var fightScreen:Control
var Enemy = "Basic"
var PlrHp = 100
var PlrMaxHp = 100
var PlrExp = 0
var PlrLvl = 1
var PlrExpGoalMult = 10
var PlrExpGoal = (PlrLvl+1)*PlrExpGoalMult
var MaxEneRange = 0
@onready var plr: CharacterBody2D = $Plr
@onready var miss_cooldown: Timer = $MissCoolDown
@onready var LvlLabel: Label = $PanelContainer/MarginContainer/HBoxContainer/Label
@onready var progress_bar: ProgressBar = $PanelContainer/MarginContainer/HBoxContainer/ProgressBar
@onready var time_progress: ProgressBar = $PanelContainer2/MarginContainer/TimeProgress
@onready var timer: Timer = $Timer
@onready var ene_attack_timer: Timer = $EneAttackTimer
@onready var explosion: AudioStreamPlayer = $Explosion
@onready var plr_hurt: AudioStreamPlayer = $PlrHurt
@onready var ene_dead: AudioStreamPlayer = $EneDead

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	time_progress.max_value = timer.wait_time


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	time_progress.value = timer.time_left
	if InFight == true:
		InCooldown = !miss_cooldown.is_stopped()
	if EneHp <= 0:
		ene_dead.play()
		ene_attack_timer.stop()
		var EneData = Globals.EnemyTable.get(Enemy)
		PlrExp += (roundi(EneData[1]*50)/randf_range(2.0,2.99))*Globals.EnemyTable.get(Enemy)[6]
		fightScreen.queue_free()
		InFight = false
		EneHp = 999
		print(timer.time_left)
		if PlrLvl < 50:
			if timer.time_left > timer.wait_time:
				timer.start(timer.time_left)
			else:
				timer.start(timer.time_left+(1.5 + PlrLvl/10))
		else:
			timer.start(timer.time_left)
		
	if PlrHp <= 0:
		Globals.game.add_child(load("res://scenes/Death.tscn").instantiate())
		queue_free()
	if PlrExp >= PlrExpGoal:
		match PlrLvl:
			1: PlrExpGoalMult = 5
			10: PlrExpGoalMult = 2.5
			20: PlrExpGoalMult = 1
			40: PlrExpGoalMult = 0.5
			80: PlrExpGoalMult = 0.25
		PlrExp = PlrExp - PlrExpGoal
		PlrLvl += 1
		PlrExpGoal = (PlrLvl+1)*PlrExpGoalMult
		PlrMaxHp = roundi(100 + 10 + PlrLvl * 1.45)
		PlrHp = PlrMaxHp
		#print(PlrLvl)
		
	LvlLabel.text = "Lvl: "+ str(PlrLvl)
	progress_bar.max_value = PlrExpGoal
	progress_bar.value = PlrExp

func _on_character_body_2d_enemy_encounter() -> void:
	if PlrHp < PlrMaxHp/2:
		PlrHp = PlrMaxHp/2
	match PlrLvl:
		1: MaxEneRange = 0
		3: MaxEneRange = 1
		5: MaxEneRange = 2
		10: MaxEneRange = 3
		20: MaxEneRange = 4
		25: MaxEneRange = 6
		30: MaxEneRange = 8
		100: MaxEneRange = 9
	var RandEne = randi_range(0,MaxEneRange)
	match RandEne:
		0: RandEne = "Basic"
		1: RandEne = "Skeleton"
		2: RandEne = "Fishy :)"
		3: RandEne = "Rubbish"
		4: RandEne = "Shark >:("
		5: RandEne = "Living bomb"
		6: RandEne = "Rat"
		7: RandEne = "Bigger rat"
		8: RandEne = "Hoodeye"
		9: RandEne = "Hexa"
	Enemy = RandEne
	var EneData = Globals.EnemyTable.get(Enemy)
	EneHp = EneData[0]
	Globals.Attack1 = Globals.AttackTable.keys().pick_random()
	Globals.Attack2 = Globals.AttackTable.keys().pick_random()
	Globals.Attack3 = Globals.AttackTable.keys().pick_random()
	Globals.Attack4 = Globals.AttackTable.keys().pick_random()
	add_child(load(Fight).instantiate())
	fightScreen = $FightScreen
	fightScreen.position = Vector2(80,72)
	InFight = true
	ene_attack_timer.start()
	print(Enemy)
	
func RunAttack(AttName:String):
	if InCooldown == false:
		var Attack = Globals.AttackTable.get(AttName)
		var AttChance = randi_range(0,100)
		if Attack[2] == "neutral":
			if AttChance <= Attack[1]:
				fightScreen.anim.play("PlrAttack")
				ene_attack_timer.start()
				if AttName == "Nuke":
					add_child(load("res://scenes/explosion.tscn").instantiate())
					explosion.play()
				#print("Player used ",AttName,". did ",Attack[0], " damage")
				var CritChance = randi_range(0,20)
				if CritChance != 20:
					EneHp -= Attack[0]*(1+PlrLvl/10)
					print("Player used ",AttName,". did ",(Attack[0]*(1+PlrLvl/10)), " damage",false)
					fightScreen.AttackFeedback((Attack[0]*(1+PlrLvl/10)),false,Attack[2],false)
				else:
					EneHp -= (Attack[0]*(1+PlrLvl/10))*2
					print("Player used a crit ",AttName,". did ",(Attack[0]*(1+PlrLvl/10))*2, " damage",false)
					fightScreen.AttackFeedback((Attack[0]*(1+PlrLvl/10))*2,true,Attack[2],false)
			else:
				miss_cooldown.start()
		elif Attack[2] == "run":
			ene_attack_timer.stop()
			fightScreen.queue_free()
			InFight = false
			EneHp = 999
		else:
			PlrHp += Attack[0]
			fightScreen.AttackFeedback((Attack[0]*(1+PlrLvl/10))*2,true,Attack[2],false)
	else:
		print("in cooldown")

func RunEnemyAttack():
	var AttackToUse = Globals.EnemyTable.get(Enemy)[randi_range(2,5)]
	var Attack = Globals.AttackTable.get(AttackToUse)
	var AttChance = randi_range(0,100)
	print(Attack[2])
	if Attack[2] == "neutral":
		if AttChance <= Attack[1]:
			plr_hurt.play()
			#print("Player used ",AttName,". did ",Attack[0], " damage")
			if AttackToUse == "Nuke":
				add_child(load("res://scenes/explosion.tscn").instantiate())
				explosion.play()
			var CritChance = randi_range(0,20)
			if CritChance != 20:
				PlrHp -= Attack[0]/(1+PlrLvl/10)
				fightScreen.AttackFeedback((Attack[0]/(1+PlrLvl/10)),false,Attack[2],true)
				$Camera2D.shake(2,0.0015)
				#fightScreen.AttackFeedback(Attack[0],false,Attack[2])
				print(PlrHp)
			else:
				PlrHp -= (Attack[0]*2)/(1+PlrLvl/10)*2
				fightScreen.AttackFeedback((Attack[0]/(1+PlrLvl/10))*2,true,Attack[2],true)
				$Camera2D.shake(3,0.0015)
				print(PlrHp)
			#fightScreen.AttackFeedback(Attack[0]*2,true,Attack[2])
		else:
			pass
	elif Attack[2] == "heal":
		EneHp += 75
		fightScreen.AttackFeedback((Attack[0]/(1+PlrLvl/10))*2,true,Attack[2],true)
	elif Attack[2] == "run":
		ene_attack_timer.stop()
		fightScreen.queue_free()
		InFight = false
		EneHp = 999
func _on_timer_timeout() -> void:
	Globals.RoundEndPlrPos = plr.position
	Globals.game.add_child(load("res://scenes/RoundEnd.tscn").instantiate())
	queue_free()


func _on_ene_attack_timer_timeout() -> void:
	RunEnemyAttack()
