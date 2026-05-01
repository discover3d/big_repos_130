### Global.gd

extends Node

# Scene resources
@onready var pickups_scene = preload("res://Scenes/items/pick_up.tscn")
@onready var enemy_scene = preload ("res://Scenes/enemies/cactus/cactus.tscn")
@onready var bullet_scene = preload("res://Scenes/items/bullets/bullet.tscn")

# Pickups
enum Pickups { AMMO, STAMINA, HEALTH }

# TileMap layers
const WATER_LAYER = 0
const GRASS_LAYER = 1
const SAND_LAYER = 2
const FOLIAGE_LAYER = 3
const EXTERIOR_1_LAYER = 4
const EXTERIOR_2_LAYER = 5
