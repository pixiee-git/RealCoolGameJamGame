extends Node
@onready var game:Game = $"../Game"
var Attack1 = "Punch"
var Attack2 = "Punch"
var Attack3 = "Punch"
var Attack4 = "Punch"

##attack config: name: [damage,accuracy,type]
var AttackTable:Dictionary = {
	#"None": [0,0,"neutral"],
	"Punch": [10,95,"neutral"],
	"Nuke": [100,25,"neutral"],
	"Flee": [0,100,"run"],
	"nibble": [5,50,"neutral"],
	"GentleWave": [15,75,"neutral"],
	"Surf": [33,99,"neutral"],
	"Bite": [20,75,"neutral"],
	"Tackle": [12,100,"neutral"],
	"Heal": [75,100,"heal"],
	"Slash": [60,100,"neutral"],
	"Thunder": [60,50,"neutral"],
}
# [hp, lvl,atk1,atk2,atk3,atk4,expMult,spr]
var EnemyTable:Dictionary = {
	"Basic": [50, randi_range(2,4),"Punch","Punch","Punch","Punch",1,"res://assets/TestEnemy.png"],
	"Skeleton": [11, randi_range(2,4),"Flee","Flee","Flee","Flee",2,"res://assets/TestEnemy.png"],
	"Fishy :)": [33, randi_range(2,4),"nibble","nibble","GentleWave","Flee",1.2,"res://assets/TestEnemy.png"],
	"Shark >:(": [110, randi_range(2,4),"Surf","Bite","GentleWave","GentleWave",1.6,"res://assets/TestEnemy.png"],
	"Rubbish": [60, randi_range(2,4),"Tackle","Tackle","Tackle","Flee",1.6,"res://assets/TestEnemy.png"],
	"Living bomb": [10, randi_range(2,4),"Nuke","Nuke","Nuke","Flee",1.1,"res://assets/TestEnemy.png"],
	"Rat": [30, randi_range(2,4),"Thunder","Thunder","Tackle","Bite",1.3,"res://assets/TestEnemy.png"],
	"Bigger rat": [60, randi_range(2,4),"Thunder","Thunder","Tackle","Bite",1.3,"res://assets/TestEnemy.png"],
	"Hoodeye": [90, randi_range(2,4),"Nuke","Bite","Bite","Tackle",2,"res://assets/TestEnemy.png"],
	"Hexa": [200, randi_range(2,4),"Tackle","Slash","GentleWave","Heal",4,"res://assets/TestEnemy.png"],
}
