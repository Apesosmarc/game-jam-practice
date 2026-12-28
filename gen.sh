
#!/usr/bin/env bash

# ==========================================
# Godot Git Practice Repository Generator
# ==========================================

PROJECT_NAME="git-practice-game"

echo "Creating Godot practice project: $PROJECT_NAME"

mkdir -p "$PROJECT_NAME"/{scenes,scripts,assets,resources}

cd "$PROJECT_NAME" || exit 1

# ------------------------------------------
# Project configuration
# ------------------------------------------

cat <<'EOF' > project.godot
; Godot Project Configuration

config_version=5

[application]
config/name="Git Practice Game"
run/main_scene="res://scenes/main.tscn"

[display]
window/size/viewport_width=640
window/size/viewport_height=360

[rendering]
renderer/rendering_method="gl_compatibility"
EOF

# ------------------------------------------
# Main Scene
# ------------------------------------------

cat <<'EOF' > scenes/main.tscn
[gd_scene load_steps=2 format=3]

[ext_resource type="Script" path="res://scripts/main.gd" id="1"]

[node name="Main" type="Node2D"]
script = ExtResource("1")

[node name="Player" type="CharacterBody2D" parent="."]
position = Vector2(320, 180)

[node name="GameManager" type="Node" parent="."]
EOF

# ------------------------------------------
# Main Script
# ------------------------------------------

cat <<'EOF' > scripts/main.gd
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
EOF

# ------------------------------------------
# Player Script
# ------------------------------------------

cat <<'EOF' > scripts/player.gd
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
EOF

# ------------------------------------------
# Enemy Script
# ------------------------------------------

cat <<'EOF' > scripts/enemy.gd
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
EOF

# ------------------------------------------
# Game Manager
# ------------------------------------------

cat <<'EOF' > scripts/game_manager.gd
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
EOF

# ------------------------------------------
# Collectible Script
# ------------------------------------------

cat <<'EOF' > scripts/collectible.gd
extends Area2D

@export var points: int = 10

func _ready():
    print("Collectible spawned.")

func collect():
    print("Collected item worth ", points, " points!")
    queue_free()
EOF

# ------------------------------------------
# Resource File
# ------------------------------------------

cat <<'EOF' > resources/player_stats.tres
[gd_resource type="Resource" format=3]

[resource]
resource_name = "PlayerStats"
EOF

# ------------------------------------------
# README
# ------------------------------------------

cat <<'EOF' > README.md
# Git Practice Game

Welcome to the Git Practice Game!

This is a small Godot project designed for learning
basic Git commands and collaborative workflows.

## Project Structure

- scenes/       Godot scenes
- scripts/      GDScript files
- assets/       Game assets
- resources/    Godot resources

## Practice Exercises

1. Initialize a Git repository.
2. Check the repository status.
3. Stage and commit the project files.
4. Modify player.gd and inspect the diff.
5. Create a new feature branch.
6. Add a new game feature.
7. Merge the feature branch.
8. Practice resolving merge conflicts.

Have fun learning Git!
EOF

# ------------------------------------------
# Git Ignore
# ------------------------------------------

cat <<'EOF' > .gitignore
.godot/
.import/
*.tmp
*.bak
.DS_Store
Thumbs.db
EOF

# ------------------------------------------
# Sample asset placeholder
# ------------------------------------------

cat <<'EOF' > assets/README.md
# Assets

Place game images, audio, and other assets here.
EOF

echo ""
echo "=========================================="
echo "Godot practice project created!"
echo "=========================================="
echo ""
echo "Project location: $(pwd)"
echo ""
echo "Next steps:"
echo "  cd $PROJECT_NAME"
echo "  git init"
echo "  git status"
echo ""
