extends Interactable

@export var item_icon: Texture
var player

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
func interact():
	if (player):
		player.inventory.add_item_icon(item_icon)
	queue_free()
