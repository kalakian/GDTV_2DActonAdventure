extends CharacterBody2D

@export var move_speed:float = 100

func _ready():
	pass


func _process(_delta):
	var move_vector:Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	velocity = move_vector * move_speed
	
	if(velocity.y < 0):
		$AnimatedSprite2D.play("move_up")
	elif(velocity.y > 0):
		$AnimatedSprite2D.play("move_down")
	elif(velocity.x > 0):
		$AnimatedSprite2D.play("move_right")
	elif(velocity.x < 0):
		$AnimatedSprite2D.play("move_left")
	else:
		$AnimatedSprite2D.stop()
	
	move_and_slide()
