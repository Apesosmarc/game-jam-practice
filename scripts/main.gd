extends Node2D

var score: int = 0

func _ready():
    print("Welcome to the Git Practice Game!")
    print("Game initialized.")

func add_score(amount: int):
    score += amount
    print("Current Score: ", score)

func reset_game():
    score = 0
    print("Game reset.")
