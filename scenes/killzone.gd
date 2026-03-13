extends Area2D

@onready var timer: Timer = $Timer
@onready var zombie_kill: AudioStreamPlayer2D = $"ZombieKill"
@onready var zombie_approaching: AudioStreamPlayer2D = $"../Zombie Approaching"

func _on_body_entered(body: Node2D) -> void:
	print("You died")
	Engine.time_scale = 0.5
	zombie_approaching.stop()
	
	zombie_kill.volume_db = 30.0
	zombie_kill.play()
	var p_collision = body.get_node_or_null("CollisionShape2D")
	if p_collision:
		# use set deferred
		p_collision.set_deferred("disabled", true)
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	zombie_kill.stop()
	get_tree().reload_current_scene()
