extends CharacterBody2D
const VITESSE = 200
@onready var terrain = get_parent().get_node("Terrain")
func _ready() -> void:
	var x = get_viewport_rect().size.x
	var y = get_viewport_rect().size.y
	print(x,y)
	position.x = x / 2
	position.y = y / 2
	gestionCamera()
	
	
#func _process(delta: float) -> void:
	#var direction = getInputVector()
	#gestionDeplacement(direction,delta,VITESSE)
	#gestionAnimation(direction)
	
func _physics_process(delta: float) -> void:
	var direction = getInputVector()
	gestionDeplacement(direction,delta,VITESSE)
	gestionInteraction()
	gestionAnimation(direction)
	move_and_slide()
	
	
func getInputVector():
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -=1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	return direction
	
func gestionDeplacement(direction : Vector2, delta : float, vitesse : float) -> void:
	if direction.length() > 0:
		velocity = direction.normalized() * vitesse
		position = position.clamp(Vector2.ZERO,get_viewport_rect().size)
	else:
		velocity = Vector2.ZERO
func gestionAnimation(direction : Vector2) -> void:
	var dictAnim = {
		Vector2(0,1) : "groudonWalkB",
		Vector2(1,0) : "groudonWalkD",
		Vector2(1,1) : "groudonWalkDB",
		Vector2(1,-1) : "groudonWalkDH",
		Vector2(-1,0) : "groudonWalkG",
		Vector2(-1,1) : "groudonWalkGB",
		Vector2(-1,-1) : "groudonWalkGH",
		Vector2(0,-1) : "groudonWalkH"
	}
	if direction.length() > 0:
		if direction in dictAnim:
			$AnimatedSprite2D.animation = dictAnim[direction]
			$AnimatedSprite2D.play()
			if  has_node("MusicHerbe") and marcheSurLHerbe() and not $MusicHerbe.playing:
				if has_node("MusicHerbe"):
					$MusicHerbe.play()
					$MusicEau.stop()
			elif has_node("MusicEau") and marcheSurLeau() and not $MusicEau.playing:
				if has_node("MusicEau"):
					$MusicEau.play()
					$MusicHerbe.stop()
				
	else:
		
		if has_node("MusicHerbe") and has_node("MusicEau"):
			$MusicHerbe.stop()
			$MusicEau.stop()
		if($AnimatedSprite2D.animation != "groudonAnimFace"):
			$AnimatedSprite2D.stop()
		
func randomCri():
	var choix = randi_range(0,3)
	
	if choix == 0:
		$Cri1.play()
	elif choix == 1:
		$Cri2.play()
	elif choix == 2:
		$Cri3.play()
	elif choix == 3:
		$Cri4.play()
			

func gestionInteraction():
	if Input.is_action_just_pressed("toucheA"):
		randomCri()
		$AnimatedSprite2D.animation = "groudonAnimFace"
		
		$AnimatedSprite2D.play()
		
		
func estComprisEntre(val,binf,bsup):
	return val >= binf and val <= bsup
	
func marcheSurLHerbe():
	var positionSurTuile = Vector2i(position.x /16, position.y /16)
	var terrainId = terrain.get_cell_source_id(positionSurTuile)
	if estComprisEntre(terrainId,1,4):
		return true
	return false
	
func marcheSurLeau():
	var positionSurTuile = Vector2i(position.x /16, position.y /16)
	var terrainId = terrain.get_cell_source_id(positionSurTuile)
	if estComprisEntre(terrainId,5,7):
		return true
	return false
	
func gestionCamera():
	$Camera2D.limit_left = 0
	$Camera2D.limit_right = get_viewport_rect().size.x
	$Camera2D.limit_bottom = get_viewport_rect().size.y
	$Camera2D.limit_top = 0
	$Camera2D.zoom.x = 3
	$Camera2D.zoom.y = 3
	
