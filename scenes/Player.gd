extends CharacterBody2D

@export var walk_speed = 200
@export var gravity = 400.0
@export var jump_speed = -240
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var jump = 0

func _physics_process(delta: float) -> void:
	# Implementasi Gravitasi
	if not is_on_floor():	
		velocity.y += delta * gravity
	else:
		jump = 0
	
	# Jump and Double jump implementation
	if Input.is_action_just_pressed("ui_up") and jump < 2:
		if is_on_floor():
			jump += 1
			velocity.y = jump_speed
		elif not is_on_floor() and jump == 1:
			jump += 1
			velocity.y = jump_speed
	
	# Walking and direction Implementation
	if Input.is_action_pressed("ui_left"):
		velocity.x = -walk_speed
		animated_sprite.flip_h = true
	elif Input.is_action_pressed("ui_right"):
		velocity.x = walk_speed
		animated_sprite.flip_h = false
	else:
		velocity.x = 0

	# Diff animated implementation
	if not is_on_floor() and Input.is_action_pressed("ui_up"):
		animated_sprite.play("jump")
	elif velocity.x != 0:
		# Jika di lantai dan bergerak
		animated_sprite.play("walk")
	else:
		# Jika di lantai dan diam
		animated_sprite.play("idle")
		
	move_and_slide()
