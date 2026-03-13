### Muh. Kemal Lathif Galih Putra
### 2206081225

---

## Latihan Mandiri: Eksplorasi Mekanika Pergerakan (Double Jump)

Dalam latihan ini, saya telah mengimplementasikan fitur **Double Jump** pada karakter platformer menggunakan Godot Engine. Fitur ini memungkinkan karakter untuk melakukan lompatan kedua saat berada di udara, memberikan fleksibilitas lebih bagi pemain untuk melakukan navigasi di dalam level. Saya juga menambahkan efek animasi ketika player sedang berjalan, idle, dan juga melompat.

### Fitur yang Diimplementasikan
* **Double Jump**: Karakter pemain dapat melakukan aksi loncat sebanyak dua kali. Lompatan kedua hanya bisa dilakukan jika pemain sudah melompat sekali dan belum menyentuh tanah.

---

### Proses Pengerjaan

Berikut adalah penjelasan mengenai logika implementasi fitur *Double Jump* yang ada pada kode `CharacterBody2D`:

1.  **Pendefinisian Variabel State**:
	Saya menggunakan sebuah variabel `jump` bertipe integer sebagai *counter* untuk menghitung berapa kali pemain menekan tombol lompat.
	```gdscript
	var jump = 0
	```

2.  **Reset Status di Lantai**:
	Logika utama dalam `_physics_process` adalah mendeteksi apakah karakter sedang berada di permukaan (lantai) menggunakan fungsi bawaan `is_on_floor()`. Jika karakter menyentuh lantai, variabel `jump` akan di-reset kembali ke `0`.
	```gdscript
	if not is_on_floor():    
		velocity.y += delta * gravity
	else:
		jump = 0
	```

3.  **Logika Percabangan Lompatan**:
	Saya menggunakan `Input.is_action_just_pressed("ui_up")` untuk mendeteksi input lompat. 
	* Kondisi `jump < 2` memastikan aksi hanya bisa dilakukan maksimal dua kali.
	* Jika karakter di lantai (`is_on_floor()`), lompatan pertama dilakukan dan `jump` menjadi 1.
	* Jika karakter di udara (`not is_on_floor()`) dan sudah melompat sekali (`jump == 1`), maka lompatan kedua dipicu dan `jump` menjadi 2.



4.  **Sinkronisasi Animasi**:
	Untuk memberikan umpan balik visual, saya menambahkan logika pada `AnimatedSprite2D`. Jika karakter sedang di udara dan tombol lompat ditekan, animasi akan berpindah ke status `"jump"`.

---

### Kode Sumber (Implementation)

```gdscript
# Implementasi Jump and Double jump
if Input.is_action_just_pressed("ui_up") and jump < 2:
	if is_on_floor():
		jump += 1
		velocity.y = jump_speed
	elif not is_on_floor() and jump == 1:
		jump += 1
		velocity.y = jump_speed
		
## Tutorial 5: Assets Creation & Integration (Zombie & Audio)

Di tutorial ini, fokusnya adalah memasukkan aset visual (*spritesheet*) dan audio ke dalam game. Saya membuat musuh berupa **Zombie** yang bisa jalan sendiri dan punya sistem suara yang dinamis.

### Fitur yang Dibuat
* **Gerak Otomatis**: Zombie dibuat simpel pakai `Node2D` dan langsung jalan ke kiri terus-menerus.
* **Suara Dinamis (Proximity)**: Pakai `AudioStreamPlayer2D` supaya suara zombie makin kencang kalau dia makin dekat dengan posisi player.
* **Killzone**: Area di sekitar zombie yang kalau disentuh player bakal memicu layar mati, suara teriak zombie, dan efek lambat (*slow motion*).

Note: BGM dan SFX nya diambil dari https://pixabay.com/sound-effects/search/dead-zombie/
