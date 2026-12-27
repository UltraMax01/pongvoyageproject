extends Sprite2D

var speed = 200

func _process(delta):
	if Input.is_key_pressed(KEY_W):
		position.y -=speed * delta

	if Input.is_key_pressed(KEY_S):
		position.y +=speed * delta
