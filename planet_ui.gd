extends Control

@export var planet_name = "Insert Planet Name"
@export var song_name = "Insert Song Name"
@export var band_name = "Insert Song Name"
@export var paragraph_text = "Lorem ipsum dolor sit amet..."
@export var song_date = 2026

@export var detection_area: NodePath
@export var song: AudioStream

@onready var songnode = $Song
@onready var croute = $MarginContainer/PanelContainer/VBoxContainer
@onready var area: Area2D = get_node_or_null(detection_area)

func _ready() -> void:
	self.visible = false

	songnode.stream = song

	$MarginContainer/PanelContainer/VBoxContainer/MarginContainer2/PlanetNameLabel.text = "[b]" + planet_name + "[/b]"
	$MarginContainer/PanelContainer/VBoxContainer/MarginContainer4/Paragraph.text = paragraph_text
	$MarginContainer/PanelContainer/VBoxContainer/MarginContainer3/SongLabel.text = "[i]'" + song_name + "'[/i] by "+band_name+" - " + str(song_date)

func _process(delta: float) -> void:
	if area == null:
		return

	var body_found := false

	for body in area.get_overlapping_bodies():
		if body is PhysicsBody2D:
			body_found = true
			break

	if body_found:
		if not songnode.playing:
			songnode.play()
			self.visible = true
	else:
		if songnode.playing:
			songnode.stop()
			self.visible = false
