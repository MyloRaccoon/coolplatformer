extends CharacterBody2D
class_name Player

const SPEED = 400
const GRAVITY = 100
const JUMP_FORCE = 1000

func _physics_process(_delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += GRAVITY
	
	if Input.is_action_just_pressed('ui_up') and is_on_floor():
		velocity.y = -JUMP_FORCE
	
	velocity.x = Input.get_axis("ui_left", "ui_right") * SPEED
	
	move_and_slide()

func kill():
	Global.death_count += 1
	position = get_tree().current_scene.spawn_point


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	kill()
