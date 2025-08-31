extends CharacterBody2D
var vitesse = 100
var direction = Vector2i.ZERO
var tempsChangementDirection = 2
func _ready() -> void:
	getPosRandom()
	setAnimationRandom()
	$Timer.wait_time = 4
	$Timer.start()
	$Timer.connect("timeout",Callable(self,"decisionDirection"))
	
func _physics_process(delta: float) -> void:
	gestionDeplacement(delta,vitesse)
	move_and_slide()
	
func getPosRandom():
	var largeurMonde = get_viewport_rect().size.x
	var hauteuMonde = get_viewport_rect().size.y
	var x = randi_range(0,largeurMonde)
	var y = randi_range(0,hauteuMonde)
	position = Vector2i(x,y)

func setAnimationRandom():
	var animations = $AnimatedSprite2D.sprite_frames.get_animation_names()
	var anim = Array(animations).pick_random()
	$AnimatedSprite2D.animation = anim
	$AnimatedSprite2D.play()
	
func decisionDirection():
	var pif = randf()
	if(pif < 0.5):
		var pif2 = randf()
		if pif2 < 0.1:
			direction = Vector2i.LEFT
		elif pif2 < 0.2:
			direction = Vector2i.RIGHT
		elif pif2 < 0.3:
			direction = Vector2i.UP
		elif pif2 < 0.4:
			direction = Vector2i.DOWN
		elif pif2 < 0.5:
			direction= Vector2i(1,1)
		elif  pif2 < 0.6:
			direction = Vector2(1,-1)
		elif  pif2 < 0.63:
			direction = Vector2(-1,-1)
		elif  pif2 < 0.5:
			direction = Vector2(-1,1)
		else:
			direction = Vector2i.ZERO
	else:
		direction = Vector2i.ZERO
		

func gestionDeplacement(delta :float, vitesse :float):
	position += direction * vitesse * delta
	position = position.clamp(Vector2.ZERO,get_viewport_rect().size)
