extends Node2D

const SPEED = 100.0 
@export var detection_range: float = 300.0

# Take player as a point reverence
@onready var player = get_parent().get_node("Player") 
@onready var zombie_approaching: AudioStreamPlayer2D = $"Zombie Approaching"


func _physics_process(delta: float) -> void:
	# Move to left
	position.x -= delta * SPEED
	
	# Sound Logic
	if player:
		var distance = position.distance_to(player.position)
		
		if distance < detection_range:
			if not zombie_approaching.playing:
				print("masuk")
				zombie_approaching.play()
			
			var volume_factor = 1.0 - (distance / detection_range)
			zombie_approaching.volume_db = linear_to_db(volume_factor) + 20.0
		else:
			# stop if further
			if zombie_approaching.playing:
				zombie_approaching.stop()
