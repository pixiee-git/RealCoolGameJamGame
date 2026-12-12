extends Node2D
class_name Game
@onready var PalSwap: ColorRect = $ColorRect
var Pallete = 0
var Title = preload("res://scenes/Title.tscn")
var Round = preload("res://scenes/ActualGame.tscn")
var Death = load("res://scenes/Death.tscn")

func _ready() -> void:
	CreateTitle()
	#print(PalSwap.get_material().get_shader_parameter("TintCol1"))
	
func CreateTitle():
	add_child(Title.instantiate())
	var TitleInstance = $Title
	TitleInstance.position = Vector2(80,0)
func _process(_delta: float) -> void:
	match  Pallete:
		0:
			PalSwap.get_material().set("shader_parameter/TintCol1",Color(0.604, 0.62, 0.247, 1.0))
			PalSwap.get_material().set("shader_parameter/TintCol2",Color(0.286, 0.42, 0.133, 1.0))
			PalSwap.get_material().set("shader_parameter/TintCol3",Color(0.055, 0.271, 0.043, 1.0))
			PalSwap.get_material().set("shader_parameter/TintCol4",Color(0.106, 0.165, 0.035, 1.0))
		1:
			PalSwap.get_material().set("shader_parameter/TintCol1",Color("f8d8a8"))
			PalSwap.get_material().set("shader_parameter/TintCol2",Color("e0a878"))
			PalSwap.get_material().set("shader_parameter/TintCol3",Color("785888"))
			PalSwap.get_material().set("shader_parameter/TintCol4",Color("002030"))
