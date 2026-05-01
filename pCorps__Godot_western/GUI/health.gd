extends ColorRect


#Node refs
@onready var value = $"../staminaAmount/value"

# Updates UI 

func update_health_ui(health, max_health): 
	value.size.x = 100 * health / max_health
