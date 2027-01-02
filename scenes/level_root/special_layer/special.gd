extends TileMapLayer

## Represent [code]x[/code] coordinate of each type of spikes in the atlas source.
enum Spike {
	STATIC,
	FALLING,
	HOMING,
	MINE,
	LEGGED,
	GHOST,
}

## The special [TileSetAtlasSource] ID.
const SOURCE_ID := 0
## Row of tiles where the special tiles live.
const TILE_ROW := 1
## Alternative tiles of special spike triggers original tile.
const ORIGIN_SPIKE := Vector2i(Spike.STATIC, TILE_ROW) # The static spike used as alt origin.


func _enter_tree() -> void:
	var used_spikes : Dictionary[Spike, Array] = {}
	
	for i in range(Spike.FALLING, Spike.GHOST + 1):
		used_spikes[i] = get_used_cells_by_id(SOURCE_ID, Vector2i(i, TILE_ROW))
	
	for type in used_spikes:
		var spikes := used_spikes[type]
		if spikes.is_empty():
			continue
		
		for spike in spikes:
			var transform_flags := 0
			
			if is_cell_flipped_h(spike):
				transform_flags |= TileSetAtlasSource.TRANSFORM_FLIP_H
			if is_cell_flipped_v(spike):
				transform_flags |= TileSetAtlasSource.TRANSFORM_FLIP_V
			if is_cell_transposed(spike):
				transform_flags |= TileSetAtlasSource.TRANSFORM_TRANSPOSE
			
			if type == Spike.FALLING and transform_flags == 0:
				set_cell(spike, SOURCE_ID, ORIGIN_SPIKE)
				continue
			
			set_cell(spike, SOURCE_ID, ORIGIN_SPIKE, type | transform_flags)
