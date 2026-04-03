extends Node


func add_item_icon(icon: Texture):
	var new_icon = TextureRect.new()
	new_icon.texture = icon
	add_child(new_icon)
