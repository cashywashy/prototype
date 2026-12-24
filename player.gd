extends CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity = Vector2.ZERO;
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	velocity.y += delta*980;
	
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 200*delta;
	if Input.is_action_pressed("ui_right"):
		velocity.x += 200*delta;
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y -= 500
		
	
	move_and_slide();
	
