extends Control

# =====================================================
# DEVLIFE - Tela de Abertura
# =====================================================

var alpha = 0.0
var fade_speed = 0.2
var fase = "fade_in"  # fade_in → espera → botoes

func _ready():
	# Começa tudo invisível
	$TextureRect.modulate = Color(0.3, 0.3, 0.3, 1.0)
	$TextureRect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$logo.modulate.a = 0.0
	$CenterContainer/VBoxContainer/titulo.modulate.a = 0.0
	$CenterContainer/VBoxContainer/Subtitulo.modulate.a = 0.0
	$CenterContainer/VBoxContainer/btnJogar.modulate.a = 0.0
	$CenterContainer/VBoxContainer/btnsair.modulate.a = 0.0

	$CenterContainer/VBoxContainer/btnJogar.hide()
	$CenterContainer/VBoxContainer/btnsair.hide()

	_aplicar_estilo_botao($CenterContainer/VBoxContainer/btnJogar)
	_aplicar_estilo_botao($CenterContainer/VBoxContainer/btnsair)

func _process(delta):
	if fase == "fade_in":
		alpha += delta * fade_speed
		var a = clamp(alpha, 0.0, 1.0)
		$logo.modulate.a = a
		$CenterContainer/VBoxContainer/titulo.modulate.a = a
		$CenterContainer/VBoxContainer/Subtitulo.modulate.a = a

		if alpha >= 1.0:
			fase = "botoes"
			_mostrar_botoes()

func _mostrar_botoes():
	$CenterContainer/VBoxContainer/btnJogar.show()
	$CenterContainer/VBoxContainer/btnsair.show()

	# Fade suave nos botões
	var tween = create_tween()
	tween.tween_property($CenterContainer/VBoxContainer/btnJogar, "modulate:a", 1.0, 0.6)
	tween.tween_property($CenterContainer/VBoxContainer/btnsair, "modulate:a", 1.0, 0.6)

func _aplicar_estilo_botao(botao: Button):
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.15, 0.15, 0.15, 0.65)  # cinza escuro ~65% opacidade
	style.border_color = Color(1, 1, 1, 1)           # borda branca
	style.border_width_top = 2
	style.border_width_bottom = 2
	style.border_width_left = 2
	style.border_width_right = 2
	style.corner_radius_top_left = 10
	style.corner_radius_top_right = 10
	style.corner_radius_bottom_left = 10
	style.corner_radius_bottom_right = 10
	botao.add_theme_stylebox_override("normal", style)

	# Hover — um pouco mais claro
	var hover = style.duplicate()
	hover.bg_color = Color(0.25, 0.25, 0.25, 0.75)
	botao.add_theme_stylebox_override("hover", hover)
	
	var pressed = style.duplicate()
	pressed.bg_color = Color(0.3, 0.3, 0.3, 0.9)
	botao.add_theme_stylebox_override("pressed", pressed)

	# Cor do texto branca
	botao.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	botao.add_theme_font_size_override("font_size", 22)

func _on_btnJogar_pressed():
	# Fade out antes de trocar de cena
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	tween.tween_callback(Callable(self, "_ir_pro_jogo"))

func _ir_pro_jogo():
	get_tree().change_scene_to_file("res://Main.tscn.tscn")
	
func _on_btnsair_pressed():
	get_tree().quit()
