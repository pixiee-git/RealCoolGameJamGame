extends CharacterBody2D
var spd = 60
var RunSpd = 120
var moving = false
@onready var encounter_timer: Timer = $EncounterTimer
@onready var round: round = $".."

signal EnemyEncounter
func _process(_delta: float) -> void:
	##movement
	var direction := Input.get_axis("left", "right")
	if round.InFight == false:
		if direction:
			velocity.x = direction * spd
		else:
			velocity.x = move_toward(velocity.x, 0, spd)
		var directionV := Input.get_axis("up", "down")
		if directionV:
			velocity.y = directionV * spd
		else:
			velocity.y = move_toward(velocity.x, 0, spd)
			
	else:
		velocity = Vector2(0,0)
		
	if velocity == Vector2(0,0):
			moving = false
	else:
		moving = true
		

	encounter_timer.paused = !moving
	move_and_slide()


func _on_encounter_timer_timeout() -> void:
	#print('ran')
	var EneChance = randi_range(0,3)
	if EneChance == 3:
		EnemyEncounter.emit()
