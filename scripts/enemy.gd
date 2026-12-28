extends CharacterBody2D

@export var movement_speed: float = 100.0

var health: int = 50

func _ready():
    print("Enemy spawned!")

func move_towards_player(player_position: Vector2):
    var direction = global_position.direction_to(player_position)

    velocity = direction * movement_speed

    move_and_slide()

func defeat():
    print("Enemy defeated!")
    queue_free()
