extends Control

@onready var left_menu = $MarginContainer/LayoutCanvas/VBoxContainer
@onready var right_menu = $MarginContainer/LayoutCanvas/VBoxContainer2
@onready var top_menu = $MarginContainer/LayoutCanvas/VBoxContainer3

# Hapus @onready di sini, kita buat jadi variabel kosong dulu
var left_start_pos: Vector2
var right_start_pos: Vector2
var top_start_pos: Vector2

func _ready() -> void:
	# 1. Sembunyikan layar agar tidak berkedip saat posisi di-reset
	visible = false
	
	# 2. MAGIC LINE: Tunggu 1 frame sampai Godot selesai menghitung Anchor & Margin UI
	await get_tree().process_frame
	
	# 3. Sekarang posisinya sudah akurat, mari kita simpan!
	left_start_pos = left_menu.position
	right_start_pos = right_menu.position
	top_start_pos = top_menu.position
	
	# 4. Geser mereka ke luar layar (Kiri ke kiri, Kanan ke kanan, Atas ke atas)
	left_menu.position.x -= 400
	right_menu.position.x += 400
	top_menu.position.y -= 200
	
	# 5. Munculkan layarnya lagi dan jalankan animasi masuk
	visible = true
	animate_in()

func animate_in() -> void:
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	tween.tween_property(left_menu, "position:x", left_start_pos.x, 0.5)
	tween.tween_property(right_menu, "position:x", right_start_pos.x, 0.5)
	tween.tween_property(top_menu, "position:y", top_start_pos.y, 0.5)

func transition_to(next_scene_path: String) -> void:
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	
	tween.tween_property(left_menu, "position:x", left_menu.position.x - 400, 0.5)
	tween.tween_property(right_menu, "position:x", right_menu.position.x + 400, 0.5)
	tween.tween_property(top_menu, "position:y", top_menu.position.y - 200, 0.5)
	
	await tween.finished
	get_tree().change_scene_to_file(next_scene_path)


func _on_profile_button_pressed() -> void:
	transition_to("res://scenes/ui/profile_menu.tscn")
