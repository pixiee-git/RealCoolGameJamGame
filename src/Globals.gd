extends Node
var Attack1 = "Punch"
var Attack2 = "Nuke"
var Attack3 = "None"
var Attack4 = "None"

##attack config: name: [damage,accuracy,type]
var AttackTable:Dictionary = {
	#"None": [0,0,"neutral"],
	"Punch": [10,95,"neutral"],
	"Nuke": [100,100,"neutral"],
}
# [hp, lvl]
var EnemyTable:Dictionary = {
	"Basic": [50, randi_range(2,4),"Punch","Punch","Punch","Punch"],
	"Skeleton": [11, randi_range(2,4),"Punch","Punch","Punch","Punch"],
}
