### Player.gd

extends CharacterBody2D

#UI variables 
var health = 100 
var max_health = 100 
var regen_health = 1 
var stamina = 100 
var max_stamina = 100 
var regen_stamina = 5
signal health_updated 
signal stamina_updated
signal ammo_pickups_updated 
signal health_pickups_updated 
signal stamina_pickups_updated

# Pickups 
enum Pickups { AMMO, STAMINA, HEALTH }
# Pickups
var ammo_pickup = 13
var health_pickup = 2
var stamina_pickup = 2 

#Bullet & attack variables
var bullet_damage = 30 
var bullet_reload_time = 1000
var bullet_fired_time = 0.5

# Node references
@onready var animation_sprite = $AnimatedSprite2D
@onready var health_bar = $UI/healthBar
@onready var stamina_bar = $UI/staminaBar
@onready var ammo_amount = $UI/ammo
@onready var stamina_amount = $UI/staminaAmount
@onready var health_amount = $UI/healthAmount


# Player states
var speed = 50
@export var walkSpeed = 50
@export var sprintSpeed = 200
var is_attacking = false

#direction and animation to be updated throughout game state
var new_direction = Vector2(0,1) #only move one spaces
var animation


func _ready(): 
	# Connect the signals to the UI components' functions 
	health_updated.connect(health_bar.update_health_ui) 
	stamina_updated.connect(stamina_bar.update_stamina_ui)
	#print (ammo_pickup)
	ammo_pickups_updated.connect(ammo_amount.update_ammo_pickup_ui)
	health_pickups_updated.connect(health_amount.update_health_pickup_ui)
	stamina_pickups_updated.connect(stamina_amount.update_stamina_pickup_ui)
	pass


	

# --------------------------------- Movement & Animations -----------------------------------
func _physics_process(delta):
	# Get player input (left, right, up/down)
	var direction: Vector2
	direction.x = Input.get_action_strength("moveRight") - Input.get_action_strength("moveLeft")
	direction.y = Input.get_action_strength("moveDown") - Input.get_action_strength("moveUp")
	# Normalize movement
	if abs(direction.x) == 1 and abs(direction.y) == 1:
		direction = direction.normalized()
	# Sprinting          
	if Input.is_action_pressed("moveSprint"):
		if stamina >= 25: 
			speed = sprintSpeed
			stamina = stamina - 0.5
			stamina_updated.emit(stamina, max_stamina)
	elif Input.is_action_just_released("moveSprint"):
		speed = walkSpeed
	# Apply movement if the player is not attacking
	var movement = speed * direction * delta
	if is_attacking == false:
		move_and_collide(movement)
		player_animations(direction)
	# If no input is pressed, idle
	if !Input.is_anything_pressed():
		if is_attacking == false:
			animation  = "idle_" + returned_direction(new_direction)	
			
func _input(event):
	#input event for our attacking, i.e. our shooting
	if event.is_action_pressed("attack"):
		#checks the current time as the amount of time passed in milliseconds since the engine started
		var now = Time.get_ticks_msec()
		if now >= bullet_fired_time and ammo_pickup > 0:
		#attacking/shooting anim
			is_attacking = true
			var animation  = "attack_" + returned_direction(new_direction)
			animation_sprite.play(animation)
			#bullet fired time to current time
			bullet_fired_time = now + bullet_reload_time
			#reduce and signal ammo change
			ammo_pickup = ammo_pickup - 1
			ammo_pickups_updated.emit(ammo_pickup)
			
		#using health consumables
	elif event.is_action_pressed("use_health"): # input set to 1
		if health > 0 && health_pickup > 0:
			health_pickup = health_pickup - 1
			health = min(health + 50, max_health)
			health_updated.emit(health, max_health)
			health_pickups_updated.emit(health_pickup) 
	#using stamina consumables      
	elif event.is_action_pressed("use_stamina"): # input set to t2
		if stamina > 0 && stamina_pickup > 0:
			stamina_pickup = stamina_pickup - 1
			stamina = min(stamina + 50, max_stamina)
			stamina_updated.emit(stamina, max_stamina)      
			stamina_pickups_updated.emit(stamina_pickup)



# Animation Direction
func returned_direction(direction : Vector2):
	#it normalizes the direction vector to make sure it has length 1 (1, or -1 up, down, left, and right) 
	var normalized_direction  = direction.normalized()
	var default_return = "side"
	
	if normalized_direction.y > 0:
		return "down"
	elif normalized_direction.y < 0:
		return "up"
	elif normalized_direction.x > 0:
		#(right)
		$AnimatedSprite2D.flip_h = false
		return "side"
	elif normalized_direction.x < 0:
		#flip the animation for reusability (left)
		$AnimatedSprite2D.flip_h = true
		return "side"
		
	#default value is empty
	return default_return
	
# Animations
func player_animations(direction : Vector2):
	#Vector2.ZERO is the shorthand for writing Vector2(0, 0).
	if direction != Vector2.ZERO:
		#update our direction with the new_direction
		new_direction = direction
		#play walk animation, because we are moving
		animation = "walk_" + returned_direction(new_direction)
		animation_sprite.play(animation)
	else:
		#play idle animation, because we are still
		animation  = "idle_" + returned_direction(new_direction)
		animation_sprite.play(animation)

# ---------------------- Consumables ------------------------------------------ 
# Add the pickup to our GUI-based inventory 

func _process(delta):
	var updated_health = min(health + regen_health * delta, max_health)
	if updated_health != health: 
		health = updated_health 
		health_updated.emit(health, max_health)
	var updated_stamina = min(stamina + regen_stamina * delta, max_stamina)
	if updated_stamina != stamina: 
		stamina = updated_stamina 
		stamina_updated.emit(stamina, max_stamina)
	pass
	

func add_pickup(item): 
	if item == Pickups.AMMO: 
		ammo_pickup = ammo_pickup + 3 # + 3 bullets 
		ammo_pickups_updated.emit(ammo_pickup) 
		print("ammo val:" + str(ammo_pickup)) 

	if item == Pickups.HEALTH: 
		health_pickup = health_pickup + 1 # + 1 health drink 
		health_pickups_updated.emit(health_pickup) 
		print("health val:" + str(health_pickup)) 

	if item == Pickups.STAMINA: 
		stamina_pickup = stamina_pickup + 1 # + 1 stamina drink 
		stamina_pickups_updated.emit(stamina_pickup) 
		print("stamina val:" + str(stamina_pickup))

# Reset Animation states
func _on_animated_sprite_2d_animation_finished():
	is_attacking = false
	
	# Instantiate Bullet	
	if animation_sprite.animation.begins_with("attack_"):
		var bullet = Global.bullet_scene.instantiate()
		bullet.damage = bullet_damage
		bullet.direction = new_direction.normalized()
		#Place it 4-5 pixels away in front of the player to simulate it coming from the guns barrel	
		bullet.position = position + new_direction.normalized() * 4 
		get_tree().root.get_node("Main").add_child(bullet)
		
		
	
	
	
	
