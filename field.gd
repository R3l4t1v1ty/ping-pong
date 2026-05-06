extends Node2D

signal score_changed(s1,s2)

var score1: int = 0
var score2: int = 0

@export var paddle_xalign: float = 0.02
@export var paddle_yalign: float = 0.5
@export var ball_offset: float = 0.02
@export var ball_speed: int = 700 # Global.ball_speed
@export var paddle_speed: int = 600
@export var robot_level: int = 2 # Global.robot_level

var ball_start : bool = false
var ball_possession : bool = true
var grace_period : bool = false
var grace_time : float = 2

@export var enemy_robot : bool = true # Global.enemy_robot

var paused : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	ball_speed = Global.ball_speed
	robot_level = Global.robot_level
	enemy_robot = Global.enemy_robot
	
	#$Bounds/FieldBoundDown.position.y = get_viewport().size.y
	#$Bounds/FieldBoundDown.position.x = get_viewport().size.x*0.5
	#$Bounds/FieldBoundRight.position.x = get_viewport().size.x
	#$Bounds/FieldBoundUp.position.x = get_viewport().size.x*0.5
	#$Bounds/FieldBoundDown/MeshInstance2D.mesh.size.x = get_viewport().size.x
	#$Bounds/FieldBoundUp/MeshInstance2D.mesh.size.x = get_viewport().size.x
	
	#$Player.position.y = get_viewport().size.y*paddle_yalign
	#$Player.position.x = get_viewport().size.x*paddle_xalign
	#$Enemy.position.y = get_viewport().size.y*paddle_yalign
	#$Enemy.position.x = get_viewport().size.x*(1-paddle_xalign)
	
	$Ball.speed = ball_speed
	$Player.speed = paddle_speed
	$Enemy.speed = paddle_speed
	$BallReappearTimer.wait_time = grace_time
	
	$Enemy.robot = enemy_robot
	if enemy_robot:
		$Enemy.bot_level = robot_level
		$Enemy.ball = $Ball
		$RobotServeTimer.wait_time = 1.+randf_range(0.,2.)
	
	$Ball.velocity = Vector2.ZERO
	score_changed.emit(0,0)
	var ri = randi_range(0,1)	
	
	if ri == 0:
		ball_possession = false
		$Ball.position = $Enemy/BallLocation.position + $Enemy.position
		if enemy_robot:
			$RobotServeTimer.start()
	else:
		ball_possession = true
		$Ball.position = $Player/BallLocation.position + $Player.position
		
		
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
		
	if ball_start or grace_period:
		return
	if ball_possession and event.is_action_pressed("player_start"):
		var direction = Vector2(1,0).rotated(randf_range(-PI/4,PI/4))
		$Ball.velocity = direction*ball_speed
		ball_start = true
	elif not ball_possession and event.is_action_pressed("enemy_start"):
		var direction = Vector2(-1,0).rotated(randf_range(-PI/4,PI/4))
		$Ball.velocity = direction*ball_speed
		ball_start = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ball_start:
		return
	if ball_possession:
		$Ball.position = $Player/BallLocation.position + $Player.position
	else:
		$Ball.position = $Enemy/BallLocation.position + $Enemy.position
	
		
func _on_field_bound_left_body_entered(body: Node2D) -> void:
	score2 += 1
	score_changed.emit(score1,score2)
	$Ball.velocity = Vector2.ZERO
	ball_possession = true
	ball_start = false
	$BallReappearTimer.start()
	$Ball.hide()
	#$Ball.position = $Player/BallLocation.position + $Player.position
	grace_period = true
	
func _on_field_bound_right_body_entered(body: Node2D) -> void:
	score1 += 1
	score_changed.emit(score1,score2)
	$Ball.velocity = Vector2.ZERO
	ball_possession = false
	ball_start = false
	$BallReappearTimer.start()
	$Ball.hide()
	grace_period = true
	#$Ball.position = $Enemy/BallLocation.position + $Enemy.position


func _on_ball_reappear_timer_timeout() -> void:
	$Ball.show()
	grace_period = false
	if enemy_robot and not ball_possession:
		$RobotServeTimer.wait_time = 1.+randf_range(0.,2.)
		$RobotServeTimer.start()


func _on_robot_serve_timer_timeout() -> void:
	var direction = Vector2(-1,0).rotated(randf_range(-PI/4,PI/4))
	$Ball.velocity = direction*ball_speed
	ball_start = true


func _on_ball_side_hit(collider: Variant) -> void:
	if collider == $Bounds/FieldBoundDown:
		$Bounds/FieldBoundDown/MeshInstance2D.modulate = Color.WHITE
		$Bounds/FieldBoundDown/TimerDown.start()
	elif collider == $Bounds/FieldBoundUp:
		$Bounds/FieldBoundUp/MeshInstance2D.modulate = Color.WHITE
		$Bounds/FieldBoundUp/TimerUp.start()
		


func _on_timer_down_timeout() -> void:
	$Bounds/FieldBoundDown/MeshInstance2D.modulate = Color("#131619")


func _on_timer_up_timeout() -> void:
	$Bounds/FieldBoundUp/MeshInstance2D.modulate = Color("#131619")
