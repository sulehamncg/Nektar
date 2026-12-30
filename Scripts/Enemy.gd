extends CharacterBody2D



# --------- VARIABLES ---------- #

@export var speed : float = 80.0
@export_enum("Sağ:1", "Sol:-1") var start_direction : int = 1
@export var turn_at_ledges : bool = true 
@export var patrol_distance : float = 0.0 

var direction : int = 1
var origin_x : float = 0.0
var is_dead : bool = false

@onready var sprite = $AnimatedSprite2D
@onready var ledge_check = $LedgeCheck

# --------- BUILT-IN FUNCTIONS ---------- #

func _ready():
	direction = start_direction
	origin_x = global_position.x
	sprite.play("Walk")
	update_direction_visuals()

	for player in get_tree().get_nodes_in_group("Player"):
		add_collision_exception_with(player)

func _physics_process(delta):
	if is_dead:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = direction * speed
	move_and_slide()

	if is_on_floor() and should_turn():
		turn_around()

# --------- CUSTOM FUNCTIONS ---------- #


func should_turn() -> bool:
	if is_on_wall():
		return true
	if turn_at_ledges and not ledge_check.is_colliding():
		return true
	if patrol_distance > 0.0:
		var offset = global_position.x - origin_x
		# Sadece sınırdan DIŞARI doğru gidiyorsa dön (aksi halde takılıp kalır)
		if abs(offset) >= patrol_distance and sign(offset) == direction:
			return true
	return false

func turn_around():
	direction *= -1
	update_direction_visuals()


func update_direction_visuals():
	sprite.flip_h = direction < 0
	ledge_check.position.x = abs(ledge_check.position.x) * direction
	ledge_check.force_raycast_update()

# --------- HASAR / ÖLÜM ---------- #


func take_hit(hit_dir : int = 0):
	if is_dead:
		return
	is_dead = true
	
	remove_from_group("Traps")
	$CollisionShape2D.set_deferred("disabled", true)
	AudioManager.enemy_hit_sfx.play()
	sprite.stop()
	spawn_hit_particles()

	var tween = create_tween()
	if hit_dir == 0:
		
		tween.tween_property(self, "scale", Vector2(1.3, 0.1), 0.15)
		tween.parallel().tween_property(self, "modulate:a", 0.0, 0.25)
	else:
		
		tween.tween_property(self, "position:x", position.x + hit_dir * 60, 0.3)
		tween.parallel().tween_property(self, "position:y", position.y - 40, 0.3)
		tween.parallel().tween_property(sprite, "rotation", hit_dir * 2.5, 0.3)
		tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)


func spawn_hit_particles():
	var particles = CPUParticles2D.new()
	particles.one_shot = true
	particles.amount = 14
	particles.lifetime = 0.5
	particles.explosiveness = 1.0
	particles.direction = Vector2(0, -1)
	particles.spread = 80.0
	particles.initial_velocity_min = 120.0
	particles.initial_velocity_max = 260.0
	particles.gravity = Vector2(0, 700)
	particles.scale_amount_min = 4.0
	particles.scale_amount_max = 8.0
	particles.color = Color(0.012, 1.0, 0.0, 1.0)
	get_parent().add_child(particles)
	particles.global_position = global_position + Vector2(0, -30)
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
