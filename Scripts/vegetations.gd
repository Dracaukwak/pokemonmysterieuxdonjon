extends TileMapLayer
var terrain
func _ready() -> void:
	print("helo")
	var nbCol  = (get_viewport_rect().size.x / 16) + 1
	var nbLigne = get_viewport_rect().size.y / 16
	terrain = get_parent().get_node("Terrain")
	placementArbres(nbCol,nbLigne)
	
	
func estComprisEntre(val :int,min :int, max :int):
	return val >= min and val <= max
	
func choixArbre():
	var proba = randf()
	
	if proba < 0.1:
		return 0
	elif proba < 0.2:
		return 1
	else:
		return -1
		
func placementArbres(nbCol :int, nbLigne :int):
	for i in range(nbLigne):
		for j in range(nbCol):
			var pos = Vector2i(j,i)
			var terrainId = terrain.get_cell_source_id(pos)
			print(terrainId)
			if estComprisEntre(terrainId,1,4):
				var choix = choixArbre()
				if choix >= 0:
					set_cell(Vector2i(j,i),choix,Vector2i(0,0))
	
