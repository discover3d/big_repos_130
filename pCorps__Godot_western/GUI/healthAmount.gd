### HealthAmount.gd
extends ColorRect

# Node ref
@onready var value = $value
@onready var player = get_tree().get_first_node_in_group("Player")

# Show correct value on load
func _ready():
	value.text = str(player.health_pickup)
	pass
	
# Update ui
func update_health_pickup_ui(health_pickup):
	print ("test")
	value.text = str(health_pickup)
