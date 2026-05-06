extends CharacterBody2D


var speed = 600
var robot = false
var ball = null
var bot_level = 0
var bot_precision = [100,75,50,25,0]
var bot_speed_bonus = [0,0,200,400,600]


func _ready() -> void:
	$MeshInstance2D.modulate = Color.from_hsv(0.2*randi_range(0,4),0.9,1.0)
	speed += bot_speed_bonus[bot_level]
func _physics_process(delta: float) -> void:
	if not robot:
		velocity.y = 0
		if Input.is_action_pressed("enemy_move_down"):
			velocity.y = speed
		if Input.is_action_pressed("enemy_move_up"):
			velocity.y = -speed
	elif ball != null:
		velocity.y = 0
		if ball.position.y < position.y:
			velocity.y = -speed
		elif ball.position.y > position.y:
			velocity.y = speed
			
		if abs(ball.position.y-position.y)<delta*speed+bot_precision[bot_level]:
			velocity.y = 0
	
	move_and_collide(velocity*delta)
	
func rotate_color():
	var color = $MeshInstance2D.modulate
	var newh = color.h+0.2
	if newh > 1.:
		newh -= 1.
	color = color.from_hsv(newh,color.s,color.v)
	$MeshInstance2D.modulate = color

func check_color(color):
	return color == $MeshInstance2D.modulate
