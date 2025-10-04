extends CharacterBody2D

const WALK_SPEED = 100.0
const RUN_SPEED = 300.0
const JUMP_VELOCITY = -400.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $AnimatedSprite2D  # tu nodo del sprite animado

func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# Salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Dirección movimiento
	var direction = Input.get_axis("ui_left", "ui_right")
	var is_running = Input.is_action_pressed("shift")  # define "shift" en InputMap
	var speed = RUN_SPEED if is_running else WALK_SPEED

	if direction != 0:
		velocity.x = direction * speed

		# Invertir sprite según dirección
		sprite.flip_h = direction < 0

		# Animaciones
		if is_running:
			sprite.play("run")  # tu animación de correr
		else:
			sprite.play("walk")  # tu animación de caminar
	else:
		velocity.x = move_toward(velocity.x, 0, WALK_SPEED)
		sprite.play("idle")

	move_and_slide()
