class_name PlayerStateJump extends PlayerState


func init() -> void:
	pass

func enter() -> void:
	player.velocity.y -= player.jump_velocity
	pass 
	
func exit() -> void:
	pass

func handle_input( _event : InputEvent ) -> PlayerState:
	if _event.is_action_pressed("jump"):
		return jump
	return next_state

func process( _delta: float ) -> PlayerState:
	return next_state

func physics_process( _delta: float ) -> PlayerState:
	if player.is_on_floor():
		return idle
	elif player.velocity.y >= 0:
		return fall
	
	player.velocity.x = player.direction.x + player.move_speed
	
	return next_state
