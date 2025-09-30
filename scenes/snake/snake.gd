extends Sprite2D

@export var speed: int = 500


func _ready():
	pass

func _process(delta):
	var direction: Vector2 = Vector2.ZERO
	if Input.is_action_pressed("right"):
		direction.x += 1
	if Input.is_action_pressed("left"):
		direction.x -= 1
	if Input.is_action_pressed("up"):
		direction.y -= 1
	if Input.is_action_pressed("down"):
		direction.y += 1
	
	if direction.length() > 0:
		direction = direction.normalized() * speed
	
	position += direction * delta
