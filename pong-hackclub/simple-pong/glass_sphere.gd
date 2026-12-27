extends Sprite2D
extends CharacterBody2D
extends RigidBody2D

var speed: float = 525.0

func _ready() -> void:
    var horizontal_direction = -1.0 if randf() < 0.5 else 1.0
    velocity = Vector2(horizontal_direction, randf_range(-0.4, 0.4)).normalized() * speed

func _physics_process(delta):
    var collision = move_and_collide(velocity * delta)
    if collision:
        velocity = velocity.bounce(collision.get_normal())
        # Reverse the y velocity if the sphere hits the top or bottom edge