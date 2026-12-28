extends Node

var current_level: int = 1
var enemies_defeated: int = 0

func _ready():
    print("Game Manager initialized.")

func next_level():
    current_level += 1
    print("Starting level: ", current_level)

func enemy_defeated():
    enemies_defeated += 1
    print("Enemies defeated: ", enemies_defeated)
