extends Node2D

@export var tile_scene: PackedScene

var tiles = []

var ysize = 48
var xsize = 64
var pixel_size = 24

var wrap = true
var paused = true
var period = 0.1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for iy in range(ysize):
		tiles.append([])
		for ix in range(xsize):
			$Grid.set_cell(Vector2(ix,iy),1,Vector2(0,0))
			tiles[iy].append(0)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("lclick"):
		var mpos = event.position
		var ix = int(mpos.x/24)
		var iy = int(mpos.y/24)
		$Grid.set_cell(Vector2(ix,iy),0,Vector2(0,0))
		tiles[iy][ix] = 1
	elif event.is_action_pressed("rclick"):
		var mpos = event.position
		var ix = int(mpos.x/24)
		var iy = int(mpos.y/24)
		$Grid.set_cell(Vector2(ix,iy),1,Vector2(0,0))
		tiles[iy][ix] = 0
		
var time = 0
func _process(delta):
	if paused:
		return
	time += delta
	if time > period:
		var to_0 = []
		var to_1 = []
		time -= period
		for iy in range(ysize):
			for ix in range(xsize):
				var num = tiles[(iy+1)%ysize][ix]+tiles[iy-1][ix]+tiles[iy][(ix+1)%xsize]+tiles[iy][ix-1]
				num += tiles[(iy+1)%ysize][(ix+1)%xsize]+tiles[iy-1][ix-1]+tiles[iy-1][(ix+1)%xsize]+tiles[(iy+1)%ysize][ix-1]
				if tiles[iy][ix] == 1:
					if num <2 or num >= 4:
						to_0.append(Vector2(ix,iy))
				else:
					if num == 3:
						to_1.append(Vector2(ix,iy))
	
		for p in to_0:
			tiles[p.y][p.x] = 0
			$Grid.set_cell(p,1,Vector2(0,0))
		for p in to_1:
			tiles[p.y][p.x] = 1
			$Grid.set_cell(p,0,Vector2(0,0))
			

func _on_paused_toggled(toggled_on: bool) -> void:
	paused = not paused


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
