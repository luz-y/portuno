extends Area2D


func _on_body_shape_entered(body_rid: RID, body: Node2D) -> void:
	if body is TileMapLayer:
		var coords = body.get_coords_for_body_rid(body_rid)
		var data = body.get_cell_tile_data(coords)
		
		if data == null:
			return
		
		if data.has_custom_data("win") and data.get_custom_data("win"):
			EventBus.player_win.emit()
			return
		
		if not data.has_custom_data("spike_type"):
			return
		
		if data.get_custom_data("spike_type") in [SpikeHandler.SpikeType.STATIC_SPIKE, SpikeHandler.SpikeType.FALLING_SPIKE]:
			EventBus.player_died.emit()
