extends ColorRect


#Node refs
@onready var value = $value

# Updates UI 

func update_stamina_ui(stamina, max_stamina): 
	value.size.x = 100 * stamina / max_stamina
