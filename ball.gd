extends CharacterBody2D

signal side_hit(collider)

var speed = 500
var direction = Vector2.ZERO

var wall_consecutive_bounces = 0
var speed_up = false

const SPEED_HARDCAP = 3000

func _ready() -> void:
	$MeshInstance2D.modulate = Color.from_hsv(0.2*randi_range(0,4),0.9,1.0)
	velocity = Vector2.ZERO
	
func _physics_process(delta: float) -> void:
	
	var old_velocity = velocity
	var coll = move_and_collide(velocity*delta)
	if coll != null:
		rotate_color()
		var collider = coll.get_collider()
		#print(collider)
		if collider is not Area2D:
			$AudioStreamPlayer.play()
		if collider is StaticBody2D:
			side_hit.emit(collider)
			wall_consecutive_bounces += 1
			if wall_consecutive_bounces > 2:
				speed_up = true
			else:
				speed_up = false
		else:
			wall_consecutive_bounces = 0
		if collider is CharacterBody2D:
			collider.rotate_color()
				
			var rvel = old_velocity-collider.velocity
			if rvel.length() < speed:
				rvel = rvel.normalized()*speed
			velocity = rvel.bounce(coll.get_normal())
			if collider.check_color($MeshInstance2D.modulate):
				velocity *= 1.5
				if velocity.length() > SPEED_HARDCAP:
					velocity = velocity.normalized()*SPEED_HARDCAP
		else:
			velocity = old_velocity.bounce(coll.get_normal())
			if speed_up:
				velocity *= 1.33
				if velocity.length() > SPEED_HARDCAP:
					velocity = velocity.normalized()*SPEED_HARDCAP
				
		
	
func rotate_color():
	var color = $MeshInstance2D.modulate
	var newh = color.h+0.2
	if newh > 1.:
		newh -= 1.
	color = color.from_hsv(newh,color.s,color.v)
	$MeshInstance2D.modulate = color
