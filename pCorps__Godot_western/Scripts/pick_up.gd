@tool
extends Area2D


enum Pickups { AMMO, STAMINA, HEALTH }
@export var item : Pickups
@onready var sprite = $Sprite2D


# Texture assets/resources var ammo_texture = preload("
var ammo_texture = preload("res://Assets/Icons/shard_01i.png") 
var stamina_texture = preload("res://Assets/Icons/potion_02e.png")
var health_texture = preload("res://Assets/Icons/potion_02a.png")

func _process(_delta):
	if Engine.is_editor_hint():
		if item == Pickups.AMMO:
			sprite.set_texture(ammo_texture)
		elif item == Pickups.HEALTH: 
			sprite.set_texture(health_texture)
		elif item == Pickups.STAMINA: 
			sprite.set_texture(stamina_texture)
	pass
	
func _ready():
	if not Engine.is_editor_hint():
		if item == Pickups.AMMO:
			sprite.set_texture(ammo_texture)
		elif item == Pickups.HEALTH: 
			sprite.set_texture(health_texture)
		elif item == Pickups.STAMINA: 
			sprite.set_texture(stamina_texture)
	pass	


func _on_body_entered(body):
	if body.name == "Player":
		body.add_pickup(item)
		#delete from scene tree 
		get_tree().queue_delete(self)
		
		
	pass # Replace with function body.
