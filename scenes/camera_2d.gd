extends Camera2D
var shaking = false
var ShakeStrengh = 1
var TimesToShake = 0
var ran = 0
func _process(_delta: float) -> void:
	if shaking == true:
		if ran < TimesToShake:
			ran += _delta
			position = Vector2(randi_range(-ShakeStrengh,ShakeStrengh),randi_range(-ShakeStrengh,ShakeStrengh))
		if ran >= TimesToShake:
			shaking = false
			
func shake(strengh:int,Times:float):
	shaking = true
	ran = 0
	ShakeStrengh = strengh
	TimesToShake = Times
