extends Node2D

@onready var viewport: Viewport = get_viewport()
@onready var viewport_size: Vector2 = get_viewport().get_visible_rect().size

var planets_count: int = 6
var planets: Array[Planet] = []
var planet_scene: PackedScene = preload("res://scenes/planet.tscn")

var planet_speed: float = 50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	planets.resize(planets_count)
	
	for i in planets_count:
		planets[i] = instance_planet()
		
		if i == 0:
			planets[i].global_position.x = randf_range(-200, 200)
		else:
			planets[i].global_position.x = planets[i-1].global_position.x + randf_range(200, 400)
			
		add_child(planets[i])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in planets_count:
		planets[i].global_position.x -= planet_speed * planets[i].scale.x * delta
		if planets[i].global_position.x <= -1224:
			planets[i].queue_free()
			planets[i] = instance_planet()
			add_child(planets[i])


func _on_spawn_timer_timeout() -> void:
	pass
	#instance_planet()


func instance_planet() -> Planet:
	var planet_instance: Planet = planet_scene.instantiate()
	
	var spawn_position_x: float = viewport_size.x + randf_range(200, 300)
	var spawn_position_y: float = randf_range(-100, viewport_size.y + 100)
	
	planet_instance.global_position = Vector2(spawn_position_x, spawn_position_y)
	
	var scale_factor = randf_range(0.1, 0.5)
	planet_instance.scale = Vector2(scale_factor, scale_factor)
	
	return planet_instance
