extends Node2D

@onready var surface: Sprite2D = $Surface
@onready var clouds_1: Sprite2D = $Clouds1
@onready var clouds_2: Sprite2D = $Clouds2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomise_planet()

func randomise_planet() -> void:	
	# load random textures for the surface and two cloud layers
	surface.texture = load("res://assets/Planets/Parts/sphere%d.png" % (randi() % 3))
	clouds_1.texture = load("res://assets/Planets/Parts/noise%02d.png" % (randi() % 28))
	clouds_2.texture = load("res://assets/Planets/Parts/noise%02d.png" % (randi() % 28))

	# randomise the colours
	surface.modulate = random_color()
	clouds_1.modulate = random_color()
	clouds_2.modulate = random_color()

func random_color() -> Color:
	var hue: float = randf()
	var saturation = randf_range(0.2, 0.8)
	var lightness = randf_range(0.2, 0.8)
	var alpha = randf_range(0.2, 0.6)
	return Color.from_hsv(hue, saturation, lightness, alpha)
