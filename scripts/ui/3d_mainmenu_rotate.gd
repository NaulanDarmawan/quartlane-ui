extends MeshInstance3D

# Kecepatan putaran (bisa diubah-ubah di Inspector nanti)
@export var rotation_speed: float = 1.5

func _process(delta: float) -> void:
	# Memutar objek pada sumbu Y (kiri-kanan) secara konstan
	rotate_y(rotation_speed * delta)
