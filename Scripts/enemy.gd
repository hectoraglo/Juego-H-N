extends KinematicBody2D

var gravity = 500
var speed = 25
var velocity = Vector2(0,0)
var moving_left = true

func _ready():
	$AnimationPlayer.play("Walk")

func _physics_process(delta):
	velocity.y += gravity * delta
	if moving_left:
		velocity.x = -speed
	else:
		velocity.x = speed
	velocity = move_and_slide(velocity, Vector2.UP)
	turn()

func turn():
	if is_on_wall() or not $RayCast2D.is_colliding():
		moving_left = !moving_left
		scale.x = -scale.x

func _on_Area2D_body_entered(body):
	if body.get_name() == "player":
		body._loseLife(position.x)
