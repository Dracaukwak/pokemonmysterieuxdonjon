extends TileMapLayer
@onready var herbe = get_parent().get_node("Herbes")
@onready var arbre = get_parent().get_node("Arbres")
@onready var arbreCouche2 = get_parent().get_node("ArbresCouche2")
@onready var maison = get_parent().get_node("Maisons")
@onready var hud = get_parent().get_node("Hud")
@onready var groudon = get_parent().get_node("Groudon")
var botsScene = load("res://Scenes/bots.tscn")
var nbBots = 15
func _ready() -> void:
	var nbCol  = (get_viewport_rect().size.x / 16) + 1
	var nbLigne = get_viewport_rect().size.y / 16
	groudon.hide()
	placementTerrain(nbCol,nbLigne)
	
	hud.connect("startGame",Callable(self,"newGame"))
	hud.connect("botsPop",Callable(self,"plusDeBotos"))
	
	
func plusDeBotos():
	nbBots+=5
	placementBots(nbBots)
	
func newGame():
	initMonde()
	
	
func initMonde():
	var nbCol  = (get_viewport_rect().size.x / 16) + 1
	var nbLigne = get_viewport_rect().size.y / 16
	var nbChemins = randi_range(2,5)
	placementTerrain(nbCol,nbLigne)
	placementRivieres(nbChemins,nbCol,nbLigne)
	placementHerbes(nbCol,nbLigne,1,herbe)
	placementArbres(nbCol,nbLigne,4,arbre)
	placementArbres(nbCol,nbLigne,8,arbreCouche2)
	placementMaisons(nbCol,nbLigne,6,maison)
	placementBots(nbBots)
	$MusicFond.play()
	groudon.show()
	
# Retourne l'identifiant d'une tuile avec une proba plus ou moins faible	
func choixTuileSol():
	var proba = randf()
	const herbe = 1
	const herbeFleurie = 2
	const paqBlc = 3
	const paqRou = 4
	if proba < 0.8:
		return herbe
	elif proba < 0.95: # proba de 0.15
		return herbeFleurie
	elif proba < 0.98: #0.03
		return paqBlc
	else:
		return paqRou #O.02

#Même fonction qu'au dessus, les tuiles sont celles de l'eau
func choixTuileEau():
	var proba = randf()
	
	if proba < 0.9:
		return 7
	elif proba < 0.95:
		return 6
	else:
		return 5
		
func choixTuileHerbe():
	var proba = randf()
	const herbe = 0
	const trefle = 1
	if proba < 0.04:
		return herbe
	elif proba < 0.06:
		return trefle
	else:
		return -1
		
		
func choixArbre():
	var proba = randf()
	const arbreUn = 3
	const arbreDeux = 4
	const arbuste = 5
	const tronc = 6
	
	if proba < 0.1:
		return arbreUn
	elif proba < 0.2: 
		return arbreDeux
	elif proba < 0.25: 
		return tronc
	elif proba < 0.3:
		return arbuste
	else:
		return -1


# ============================================== Gestion Sol ==================================================	

#Place des tuiles sols sur l'ensenmble de la matrice 	
func placementTerrain(nbCol : int, nbLigne :int) -> void:
	for ligne in range(nbLigne):
		for col in range(nbCol):
			var id = choixTuileSol()
			set_cell(Vector2i(col,ligne),id,Vector2i(0,0))


# ============================================== Gestion Rivières ==================================================	

#Place une rivière selon le sens la courbe sinus est verticale ou horizontale
#Un decalage aléatoire est appliqué comme point de départ 
func placementRiviere(nbLigne : int, nbCol: int, sens : int):
	var decalage = randi_range(0,nbCol) 
	var pos
	if(sens):
		for i in range(nbLigne):
			pos = Vector2i(decalage+(sin(i)*1.3), i)
			placementTuileEau(pos, Vector2i(2,2))
	else:
		for i in range(nbCol):
			pos = Vector2i(i, decalage+(sin(i)*1.3))
			placementTuileEau(pos, Vector2i(2,2))
	
		
#Place des rivières avec un sens aléatoire		
func placementRivieres(nbChemins : int, nbCol : int, nbLigne : int):
	print("placement de " , nbChemins, " riviere")
	for i in range(nbChemins):
		var sens = randi_range(0,1)
		placementRiviere(nbLigne,nbCol,sens)
	
#procédure pour placer un ensemble de tuile étant donné une dimension personnalisée	
func placementTuileEau(pos : Vector2i, dimensionTuile : Vector2i):
	var nbCol = dimensionTuile.x
	var nbLigne = dimensionTuile.y
	for ligne in range(nbLigne):
		for col in range(nbCol):
			var idEau = choixTuileEau()
			var tuilePosAtlas = Vector2i(col,ligne)
			set_cell(pos + tuilePosAtlas,idEau,Vector2i(0,0))

#pour mieux visualier, sert plus 			
func placementTuile2x2(pos : Vector2i, id : int):
	set_cell(pos, id, Vector2i(0,0))
	set_cell(pos + Vector2i(1,0), id, Vector2i(1,0))
	set_cell(pos + Vector2i(0,1), id, Vector2i(0,1))
	set_cell(pos + Vector2i(1,1), id, Vector2i(1,1))

# ============================================== Fonctions utilitaires ==================================================	
func estComprisEntre(val :int,binf :int, bsup :int):
	return val >= binf and val <= bsup
	
# ============================================== Gestion arbres ==================================================	

		
func placementArbres(nbCol :int, nbLigne :int,pas : int, layer: TileMapLayer):
	for i in range(0,nbLigne-2,pas):
		for j in range(0,nbCol-2,pas):
			var pos = Vector2i(j+1,i+2) # la pos du tronc ?
			var terrainId = get_cell_source_id(pos)
			
			if estComprisEntre(terrainId,1,4):
				var choix = choixArbre()
				if choix >= 0:
					placementMultiTuile(pos,choix,Vector2i(3,3),layer)
					#print(terrainId)
	
func placementMultiTuile(pos: Vector2i, id :int, dimensionTuile: Vector2i, layer: TileMapLayer):
	var nbCol = dimensionTuile.x
	var nbLigne = dimensionTuile.y
	
	for l in range(nbLigne):
		for col in range(nbCol):
			var tuilePosAtlas = Vector2i(col,l)
			layer.set_cell(pos+tuilePosAtlas,id,tuilePosAtlas)
# ============================================== Gestion Herbe ==================================================	
func placementHerbes(nbCol :int, nbLigne :int,pas : int, layer: TileMapLayer):
	for i in range(0,nbLigne,pas):
		for j in range(0,nbCol,pas):
			var id = choixTuileHerbe()
			var terrainId = get_cell_source_id(Vector2i(j,i))
			if(estComprisEntre(terrainId,0,4)):
				layer.set_cell(Vector2i(j,i),id,Vector2i(0,0))
			

# ============================================== Gestion Maison ==================================================	
func choixMaison():
	var proba = randf()
	const idMaisonUn = 0
	if proba < 0.15:
		return idMaisonUn
	else:
		return -1
		
func espaceLibrePourMaison(pos: Vector2i, dimension: Vector2i):
	for y in range(dimension.y):
		for x in range(dimension.x):
			var checkPos = pos + Vector2i(x,y)
			var terrainId = get_cell_source_id(checkPos)
			if not estComprisEntre(terrainId,1,4):
				return false
			if arbre.get_cell_source_id(checkPos) != -1:
				return false
			if arbreCouche2.get_cell_source_id(checkPos) != -1:
				return false
	return true
				
func placementMaisons(nbCol: int, nbLigne: int, pas: int, layer: TileMapLayer):
	var dimension = Vector2i(5,6)
	for l in range(0,nbLigne,pas):
		for col in range(0,nbCol,pas):
			
			var pos = Vector2i(col,l)
			if espaceLibrePourMaison(pos,dimension):
				var choix = choixMaison()
				if choix>=0:
					placementMultiTuile(pos,choix,dimension,layer)
			
# ============================================== Gestion bots ==================================================

func placementBot():
	var bot = botsScene.instantiate()
	add_child(bot)

func placementBots(nbBots :int):
	for i in range(nbBots):
		placementBot()
