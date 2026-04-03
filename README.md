# TUTORIAL 7

Pada tutorial ini saya belajar dasar-dasar dalam membuat game 3D.

Pertama-tama saya membuat sebuah player scene dengan root node CharacterBody3D dan beberapa child node yaitu MeshInstance untuk visual player, CollisionShape3d, dan Node3D untuk Head player.
Lalu pada head player saya menambahkan camera serta raycast untuk pengecekkan interactable.
Pada player saya menambahkan script untuk movement 3d dan camera yang mengikuti cursor. Pada raycast saya menambahkan script untuk bisa interact jika colliding dengan Interactable.

Saya membuat script switch yang di attach ke node StaticBody3D milik node Switch di level template, script switch extends dari script interactable dan override fungsi interact untuk mematikan light.

Setelah itu saya membuat level baru dengan menggunakan CSG, dan dengan memanfaatkan flip faces dan union pada CSGCombiner3D, saya bisa membuat 2 room dengan jurang ditengah.
Saya juga membuat sebuah object baru bernama lamp dengan mengkombinasikan CSG dan memberikan material.

Lalu saya membuat script area_trigger untuk cek jika colliding dengan player, saya membuat goal pada level 1 yang akan pindah ke win_screen dan membuat jurang di level 1 mengulang level 1.


# Latihan Mandiri
1. Saya mengimplementasikan sprint dan couch untuk movement player, player dapat memencet shift untuk run dan alt untuk crouch.
Saya membagi speed movement menjadi 3 (normal, run, crouch) dan menggunakan speed yang sesuai untuk movement.
Ketika player crouch maka movement speed berubah dan head player akan turun agar seolah olah menunduk.
Ketika player run maka movement speed berubah selama player memiliki energy, jika energy habis maka player harus pencet shift lagi. energy akan regenerasi jika player tidak run.
Saya juga menambahkan progress bar untuk energy agar player bisa lihat energy saat ini

2. Saya membuat sebuah scene area3d baru bernama collectable item yang punya export variable icon. collectable item extends interactable dan jika di interact akan memasukkan diri sendiri ke inventory player.
script collectable item akan mencari node pertama yang ada di group "Player" dan lalu memanggil fungsi milik inventory player.
Saya membuat inventory player dengan HBoxContainer dan memiliki fungsi menerima texture dan membuat childnode TextureRect dengan texture yang diterima.
