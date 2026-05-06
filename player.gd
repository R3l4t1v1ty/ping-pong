extends CharacterBody2D


var speed = 600

var cooldown : bool = false

func _ready() -> void:
	$MeshInstance2D.modulate = Color.from_hsv(0.2*randi_range(0,4),0.9,1.0)

func _input(event: InputEvent) -> void:
	if cooldown:
		return
	if event.is_action_pressed("cycle_colors_back"):
		cooldown = true
		$ColorCycleCooldown.start()
		rotate_color(-0.2)
	elif event.is_action_pressed("cycle_colors_forward"):
		cooldown = true
		$ColorCycleCooldown.start()
		rotate_color()
func _physics_process(delta: float) -> void:
	velocity.y = 0
	if Input.is_action_pressed("player_move_down"):
		velocity.y = speed
	if Input.is_action_pressed("player_move_up"):
		velocity.y = -speed
	
	move_and_collide(velocity*delta)
	
func rotate_color(ang: float = 0.2):
	var color = $MeshInstance2D.modulate
	var newh = color.h+ang
	if newh > 1.:
		newh -= 1.
	elif newh < 0.:
		newh += 1.
	color = color.from_hsv(newh,color.s,color.v)
	$MeshInstance2D.modulate = color

func check_color(color):
	return color == $MeshInstance2D.modulate


func _on_color_cycle_cooldown_timeout() -> void:
	cooldown = false
