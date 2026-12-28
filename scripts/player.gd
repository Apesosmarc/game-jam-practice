extends CharacterBody2D

@export var speed: float = 200.0

var health: int = 100

func _physics_process(delta):
    var direction = Vector2.ZERO

    direction.x = Input.get_axis("ui_left", "ui_right")
    direction.y = Input.get_axis("ui_up", "ui_down")

    velocity = direction.normalized() * speed

    move_and_slide()

func take_damage(amount: int):
    health -= amount
    print("Player health: ", health)

func heal(amount: int):
    health += amount
    print("Player healed!")
