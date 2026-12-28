extends Area2D

@export var points: int = 10

func _ready():
    print("Collectible spawned.")

func collect():
    print("Collected item worth ", points, " points!")
    queue_free()
