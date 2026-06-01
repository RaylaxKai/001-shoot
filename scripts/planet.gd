class_name Planet
extends Node2D

@onready var surface: Sprite2D = $Surface
@onready var clouds_1: Sprite2D = $Clouds1
@onready var clouds_2: Sprite2D = $Clouds2
@onready var light: Sprite2D = $Light
@onready var glow: Sprite2D = $Glow

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomise_planet()

func randomise_planet() -> void:	
	# load random textures for the surface and two cloud layers
	surface.texture = load("res://assets/Planets/Parts/sphere%d.png" % (randi() % 3))
	clouds_1.texture = load("res://assets/Planets/Parts/noise%02d.png" % (randi() % 28))
	clouds_2.texture = load("res://assets/Planets/Parts/noise%02d.png" % (randi() % 28))
	light.texture = load("res://assets/Planets/Parts/light%d.png" % (randi() % 11))

	# randomise the colours
	surface.modulate = random_color()
	clouds_1.modulate = random_color()
	clouds_2.modulate = random_color()
	light.modulate = random_color()
	glow.modulate = random_color()
	
	# surface should not be transparant but should be darker
	surface.modulate.a = 1.0
	surface.modulate.v = randf_range(0.2, 0.5)
	
	# light layer should match surface layer, randomised slightly
	var light_hue: float = randf_range(surface.modulate.h - 0.05, surface.modulate.h + 0.05)
	var light_alpha: float = randf_range(0.2, 0.4)
	light.modulate.h = light_hue
	light.modulate.a = light_alpha
	
	# glow layer should match clouds 1 layer, randomised slightly
	var glow_hue: float = randf_range(clouds_1.modulate.h - 0.05, clouds_1.modulate.h + 0.05)
	var glow_alpha: float = randf_range(0.3, 0.8)
	glow.modulate.h = glow_hue
	glow.modulate.a = glow_alpha

func random_color() -> Color:
	var hue: float = randf()
	var saturation = randf_range(0.2, 0.8)
	var lightness = randf_range(0.2, 0.8)
	var alpha = randf_range(0.2, 0.6)
	return Color.from_hsv(hue, saturation, lightness, alpha)
