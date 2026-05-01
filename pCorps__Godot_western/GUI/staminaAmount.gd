### StaminaAmount.gd
extends ColorRect

# Node ref
@onready var value = $value
@onready var player = get_tree().get_first_node_in_group("Player")

# Show correct value on load
func _ready():
	value.text = str(player.stamina_pickup)
	pass
# Update ui
func update_stamina_pickup_ui(stamina_pickup):
	value.text = str(stamina_pickup)
	print ("oi oi oi ")
	pass
