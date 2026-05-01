### AmmoAmount.gd
extends ColorRect

# Node ref
@onready var value = $value
@onready var player = get_tree().get_first_node_in_group("Player")

# Show correct value on load
func _ready():
	value.text = str(player.ammo_pickup)	
	pass
	
# Update ui
func update_ammo_pickup_ui(ammo_pickup):
	value.text = str(ammo_pickup)
