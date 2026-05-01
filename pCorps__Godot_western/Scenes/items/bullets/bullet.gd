### Bullets.gd
extends Area2D

# Node refs
@onready var tilemap = get_tree().root.get_node("Main/Map")
@onready var animated_sprite = $AnimatedSprite2D

# Bullet variables
var speed = 80
var direction : Vector2
var damage

# ---------------- Bullet -------------------------
# Position
func _process(delta):
	position = position + speed * delta * direction
	
# Collision
#func get_custom_data_at(position: Vector2, custom_data_name: String) -> Variant:
	#var data = get_tile_data_at(position)
	#return data.get_custom_data(custom_data_name)

func _on_body_entered(body):
	# Ignore collision with Player
	
	####### messing around with tildata.   
	#print (position, "this one")
	#var local_position: Vector2 = tilemap.local_to_map(position)
	#print (local_position)
	#var tileData = body.get_cell_tile_data(0, local_position)
	#var custom_data = tileData.get_custom_data_by_layer_id("Exterior")
	#if tileData.get_custom_data("Exterior") == null:
	#	print("a")
	#else:
	#	print ("b")
	#var custom_data = tileData.get_custom_data_layer_by_name("water")
	#print (custom_data)
	
		#
		
	#print (body.get_cell_tile_data(0, local_position))
	
	if body.is_in_group("player"):
		return
	# Ignore collision with Water
	if body.name == "Map":
		#water == Layer 0
		if tilemap.get_layer_name(Global.WATER_LAYER):  
			print (tilemap.get_layer_name(Global.WATER_LAYER))	
			# returns Water, even when layer isn't water
			## return  ## rem'd for demonstration
		if tilemap.get_layer_name(Global.EXTERIOR_1_LAYER):
			print (tilemap.get_layer_name(Global.EXTERIOR_1_LAYER))
			animated_sprite.play("impact")
		if tilemap.get_layer_name(Global.EXTERIOR_2_LAYER):
			animated_sprite.play("impact")
			print (tilemap.get_layer_name(Global.EXTERIOR_2_LAYER))
	# If the bullets hit an enemy, damage them
	if body.is_in_group("enemy"):
		body.hit(damage)
	# Stop the movement and explode
	direction = Vector2.ZERO
	animated_sprite.play("impact")

# Remove
func _on_animated_sprite_2d_animation_finished():
	if animated_sprite.animation == "impact":
		get_tree().queue_delete(self)

# Self-destruct
func _on_timer_timeout():
	animated_sprite.play("impact")
