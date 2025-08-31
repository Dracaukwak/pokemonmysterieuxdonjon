extends CanvasLayer

signal  startGame
signal botsPop
func _ready() -> void:
	initBoutonStart()
	initLabel()
	var nbMots = randi_range(4,10)
	ecrireTexte(getRandomPhrase(nbMots))
	$BoutonStart.pressed.connect(boutonStartPressed)
	$ButtonBots.pressed.connect(boutonBotPressed)
	$AnimalCrossingTitle.play()
	initBoutonBot()

func boutonBotPressed():
	botsPop.emit()
	
func boutonStartPressed():
	$Texte.hide()
	$BoutonStart.hide()
	$ButtonBots.hide()
	$AnimalCrossingTitle.stop()
	$CliqueSound.play()
	startGame.emit()
	
func initBoutonBot():
	$ButtonBots.text = "Plus de bots"
	$ButtonBots.add_theme_color_override("font_color",Color.CORNFLOWER_BLUE)
	$ButtonBots.add_theme_font_size_override("font_size",36)
	$ButtonBots.add_theme_constant_override("line_spacing",5)
	var styleNormal = StyleBoxFlat.new()
	styleNormal.bg_color = Color.CORNSILK
	styleNormal.corner_radius_bottom_left = 8
	styleNormal.corner_radius_bottom_right = 8
	styleNormal.corner_radius_top_left = 8
	styleNormal.corner_radius_top_right = 8
	styleNormal.border_color = Color.DARK_SLATE_GRAY
	$ButtonBots.add_theme_stylebox_override("normal",styleNormal)
	$ButtonBots.position.x = 650
	$ButtonBots.position.y = 500
	
func initBoutonStart():
	$BoutonStart.text = " Start "
	$BoutonStart.add_theme_color_override("font_color",Color.CORNFLOWER_BLUE)
	$BoutonStart.add_theme_font_size_override("font_size",36)
	$BoutonStart.add_theme_constant_override("line_spacing",5)
	var styleNormal = StyleBoxFlat.new()
	styleNormal.bg_color = Color.CORNSILK
	styleNormal.corner_radius_bottom_left = 8
	styleNormal.corner_radius_bottom_right = 8
	styleNormal.corner_radius_top_left = 8
	styleNormal.corner_radius_top_right = 8
	styleNormal.border_color = Color.DARK_SLATE_GRAY
	$BoutonStart.add_theme_stylebox_override("normal",styleNormal)
	
	var styleHover = StyleBoxFlat.new()
	styleNormal.bg_color = Color.NAVAJO_WHITE
	styleNormal.corner_radius_bottom_left = 8
	styleNormal.corner_radius_bottom_right = 8
	styleNormal.corner_radius_top_left = 8
	styleNormal.corner_radius_top_right = 8
	styleNormal.border_color = Color.SADDLE_BROWN

func initLabel():
	$Texte.add_theme_color_override("font_color",Color.CADET_BLUE)
	$Texte.add_theme_color_override("font_shadow_color",Color.BLACK)
	$Texte.add_theme_font_size_override("font_size",24)
	$Texte.add_theme_constant_override("line_spacing",5)
	$Texte.position = Vector2(749.5,300.0)
	# Couleurs du texte
	$Texte.add_theme_color_override("font_color", Color.WHITE)
	$Texte.add_theme_color_override("font_shadow_color", Color.BLACK)
	$Texte.add_theme_font_size_override("font_size", 26)
	$Texte.add_theme_constant_override("line_spacing", 6)

	# Style de fond (comme une boîte HUD)
	var style = StyleBoxFlat.new()
	style.bg_color = Color.DARK_SLATE_GRAY
	style.border_color = Color.AQUA
	style.set_border_width_all(3)
	style.shadow_color = Color.AQUAMARINE
	style.shadow_size = 30
	style.corner_radius_top_left = 12
	style.corner_radius_top_right = 12
	style.corner_radius_bottom_left = 12
	style.corner_radius_bottom_right = 12
	style.content_margin_left = 8
	style.content_margin_right = 8
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	$Texte.add_theme_stylebox_override("normal", style)
	
func ecrireTexte(texte):
	$Texte.text = ""
	$Texte.show()
	for i in range(len(texte)):
		$Texte.text = texte.substr(0,i+1)
		await get_tree().create_timer(0.1).timeout
		

func getRandomVoyelle():
	const VOYELLES = ["a", "e", "i", "o", "u"]
	return VOYELLES.pick_random()
	
func getRandomConsonne():
	const CONSONNES = ["b","p","r","s","t"]
	return CONSONNES.pick_random()

func getRandomMot(tailleMot: int):
	var mot =""
	if tailleMot == 1:
		return getRandomVoyelle()
	else:
		for i in range(tailleMot):
			if i % 2 == 0:
				mot+=getRandomConsonne()
			else:
				mot+=getRandomVoyelle()
		return mot
		
	
func getRandomPhrase( nbMots: int):
	var phrase = ""
	for i in range(nbMots):
		var tailleMot = randi_range(1,7)
		phrase+= getRandomMot(tailleMot)
		phrase+= " "
	return phrase
