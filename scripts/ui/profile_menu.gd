extends Control

# 1. Referensi UI Utama (untuk animasi masuk/keluar layar)
@onready var sidebar = $MarginContainer/LayoutCanvas/VBoxContainer
@onready var close_btn = $MarginContainer/LayoutCanvas/VBoxContainer2
@onready var main_content = $MarginContainer/LayoutCanvas/MainContent

# 2. Referensi Konten di dalam MainContent (untuk animasi ganti tab)
@onready var profile_content = $MarginContainer/LayoutCanvas/MainContent/ProfileContent
@onready var settings_content = $MarginContainer/LayoutCanvas/MainContent/SettingsContent
@onready var credits_content = $MarginContainer/LayoutCanvas/MainContent/CreditsContent

var sidebar_start_pos: Vector2
var close_start_pos: Vector2
var content_start_pos: Vector2

# Variabel untuk melacak konten mana yang sedang aktif
var current_content: Control = null

func _ready() -> void:
	visible = false
	await get_tree().process_frame
	
	# Simpan posisi awal untuk animasi layar
	sidebar_start_pos = sidebar.position
	close_start_pos = close_btn.position
	content_start_pos = main_content.position
	
	# Geser elemen ke luar layar (Setup sebelum animasi)
	sidebar.position.x -= 400
	close_btn.position.y -= 200
	main_content.position.x += 1000
	
	# Sembunyikan semua konten dan buat transparan (alpha = 0)
	profile_content.visible = false
	settings_content.visible = false
	credits_content.visible = false
	profile_content.modulate.a = 0
	settings_content.modulate.a = 0
	credits_content.modulate.a = 0
	
	visible = true
	animate_in()
	
	# Tampilkan Profile sebagai halaman default saat menu dibuka
	switch_content(profile_content)

# Animasi saat Profile Menu pertama kali dibuka
func animate_in() -> void:
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(sidebar, "position:x", sidebar_start_pos.x, 0.5)
	tween.tween_property(close_btn, "position:y", close_start_pos.y, 0.5)
	tween.tween_property(main_content, "position:x", content_start_pos.x, 0.6)

# Animasi saat tombol Close (X) ditekan untuk kembali ke Main Menu
func transition_to(next_scene_path: String) -> void:
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	tween.tween_property(sidebar, "position:x", sidebar.position.x - 400, 0.5)
	tween.tween_property(close_btn, "position:y", close_btn.position.y - 200, 0.5)
	tween.tween_property(main_content, "position:x", main_content.position.x + 1000, 0.5)
	
	await tween.finished
	get_tree().change_scene_to_file(next_scene_path)

# --- FUNGSI ANIMASI GANTI KONTEN ---
func switch_content(new_content: Control) -> void:
	# Jika mengeklik tombol yang sama, jangan lakukan apa-apa
	if current_content == new_content:
		return 
		
	# 1. Jika ada konten yang sedang tampil, animasikan Fade Out
	if current_content != null:
		var tween_out = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		tween_out.tween_property(current_content, "modulate:a", 0.0, 0.2)
		await tween_out.finished
		current_content.visible = false # Sembunyikan sepenuhnya agar tidak bisa diklik
		
	# 2. Siapkan konten baru dan animasikan Fade In
	current_content = new_content
	current_content.visible = true
	
	var tween_in = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tween_in.tween_property(current_content, "modulate:a", 1.0, 0.3)


func _on_close_button_pressed() -> void:
	transition_to("res://scenes/ui/main_menu.tscn")


func _on_profile_button_pressed() -> void:
	switch_content(profile_content)


func _on_settings_button_pressed() -> void:
	switch_content(settings_content)


func _on_credits_button_pressed() -> void:
	switch_content(credits_content)
