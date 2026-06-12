// physics.odin — Ergonomic Odin wrapper around raw joltc bindings.
package physics

ObjLayer_NonMoving :: JPH_ObjectLayer(0)
ObjLayer_Moving   :: JPH_ObjectLayer(1)
_NUM_OBJECT_LAYERS :: u32(2)

BroadPhaseLayer_Default :: JPH_BroadPhaseLayer(0)
_NUM_BROAD_PHASE_LAYERS :: u32(1)

DEFAULT_MAX_BODIES              :: 1024
DEFAULT_MAX_BODY_PAIRS          :: 1024
DEFAULT_MAX_CONTACT_CONSTRAINTS :: 1024
DEFAULT_COLLISION_STEPS         :: 1

Physics_World :: struct {
	job_system:                    JPH_JobSystem,
	physics_system:                JPH_PhysicsSystem,
	body_interface:                JPH_BodyInterface,
	broad_phase_layer_interface:   JPH_BroadPhaseLayerInterface,
	object_layer_pair_filter:      JPH_ObjectLayerPairFilter,
	object_vs_broad_phase_filter:  JPH_ObjectVsBroadPhaseLayerFilter,
}

@(require_results)
world_init :: proc(allocator := context.temp_allocator) -> (w: Physics_World) {
	context.allocator = allocator

	if !jph_init() {
		panic("jph_init() failed")
	}

	// --- Job system ---
	js_config := JobSystemThreadPoolConfig {
		maxJobs     = JPH_MAX_PHYSICS_JOBS,
		maxBarriers = JPH_MAX_PHYSICS_BARRIERS,
		numThreads  = -1, // Use all available threads
	}
	w.job_system = jph_job_system_thread_pool_create(&js_config)

	// --- Broad-phase layer interface (Mask variant) ---
	w.broad_phase_layer_interface = jph_broad_phase_layer_interface_mask_create(_NUM_BROAD_PHASE_LAYERS)
	jph_broad_phase_layer_interface_mask_configure_layer(
		w.broad_phase_layer_interface,
		BroadPhaseLayer_Default,
		~u32(0), // include all groups
		0,       // exclude none
	)

	// --- Object layer pair filter (Table variant — all collide by default) ---
	w.object_layer_pair_filter = jph_object_layer_pair_filter_table_create(_NUM_OBJECT_LAYERS)
	// Table defaults to everything colliding, so no extra config needed.

	// --- Object-vs-broad-phase filter (Mask variant) ---
	w.object_vs_broad_phase_filter = jph_object_vs_broad_phase_layer_filter_mask_create(
		w.broad_phase_layer_interface,
	)

	// --- Physics system ---
	physics_settings := JPH_PhysicsSystemSettings {
		maxBodies                    = DEFAULT_MAX_BODIES,
		numBodyMutexes               = 0, // auto
		maxBodyPairs                 = DEFAULT_MAX_BODY_PAIRS,
		maxContactConstraints        = DEFAULT_MAX_CONTACT_CONSTRAINTS,
		broadPhaseLayerInterface     = w.broad_phase_layer_interface,
		objectLayerPairFilter        = w.object_layer_pair_filter,
		objectVsBroadPhaseLayerFilter = w.object_vs_broad_phase_filter,
	}
	w.physics_system = jph_physics_system_create(&physics_settings)

	// --- Body interface (cached for performance) ---
	w.body_interface = jph_physics_system_get_body_interface(w.physics_system)

	return
}

world_update :: proc(w: ^Physics_World, delta_time: f32, collision_steps := i32(DEFAULT_COLLISION_STEPS)) {
	jph_physics_system_update(w.physics_system, delta_time, collision_steps, w.job_system)
}

world_shutdown :: proc(w: ^Physics_World) {
	jph_physics_system_destroy(w.physics_system)
	jph_job_system_destroy(w.job_system)
	jph_shutdown()
}

world_set_gravity :: proc(w: ^Physics_World, x, y, z: f32) {
	g := JPH_Vec3{x, y, z}
	jph_physics_system_set_gravity(w.physics_system, &g)
}

world_get_gravity :: proc(w: ^Physics_World) -> (x, y, z: f32) {
	g: JPH_Vec3
	jph_physics_system_get_gravity(w.physics_system, &g)
	return g.x, g.y, g.z
}

world_optimize_broad_phase :: proc(w: ^Physics_World) {
	jph_physics_system_optimize_broad_phase(w.physics_system)
}

// ---------------------------------------------------------------------------
// Shape factories — return Jolt Shape handles (JPH_Shape).
// Remember to jph_shape_destroy() when done.
// ---------------------------------------------------------------------------

make_box_shape :: proc(half_x, half_y, half_z: f32) -> JPH_Shape {
	he := JPH_Vec3{half_x, half_y, half_z}
	return (JPH_Shape)(jph_box_shape_create(&he, JPH_DEFAULT_CONVEX_RADIUS))
}

make_sphere_shape :: proc(radius: f32) -> JPH_Shape {
	return (JPH_Shape)(jph_sphere_shape_create(radius))
}

make_capsule_shape :: proc(half_height, radius: f32) -> JPH_Shape {
	return (JPH_Shape)(jph_capsule_shape_create(half_height, radius))
}

// ---------------------------------------------------------------------------
// Body helpers
// ---------------------------------------------------------------------------

body_add :: proc(
	w:           ^Physics_World,
	shape:       JPH_Shape,
	pos_x, pos_y, pos_z: f32,
	rot_x, rot_y, rot_z, rot_w: f32,
	motion_type: JPH_MotionType = .Dynamic,
	object_layer: JPH_ObjectLayer = ObjLayer_Moving,
) -> JPH_BodyID {
	pos := JPH_RVec3{pos_x, pos_y, pos_z}
	rot := JPH_Quat{rot_x, rot_y, rot_z, rot_w}

	settings := jph_body_creation_settings_create3(shape, &pos, &rot, motion_type, object_layer)
	defer jph_body_creation_settings_destroy(settings)

	return jph_body_interface_create_and_add_body(w.body_interface, settings, .Activate)
}

body_remove :: proc(w: ^Physics_World, body_id: JPH_BodyID) {
	jph_body_interface_remove_and_destroy_body(w.body_interface, body_id)
}

body_get_position :: proc(w: ^Physics_World, body_id: JPH_BodyID) -> (x, y, z: f32) {
	pos: JPH_RVec3
	jph_body_interface_get_center_of_mass_position(w.body_interface, body_id, &pos)
	return pos.x, pos.y, pos.z
}

body_get_rotation :: proc(w: ^Physics_World, body_id: JPH_BodyID) -> (rx, ry, rz, rw: f32) {
	rot: JPH_Quat
	jph_body_interface_get_rotation(w.body_interface, body_id, &rot)
	return rot.x, rot.y, rot.z, rot.w
}

body_set_position :: proc(w: ^Physics_World, body_id: JPH_BodyID, x, y, z: f32) {
	pos := JPH_RVec3{x, y, z}
	jph_body_interface_set_position(w.body_interface, body_id, &pos, .Activate)
}

body_set_rotation :: proc(w: ^Physics_World, body_id: JPH_BodyID, qx, qy, qz, qw: f32) {
	rot := JPH_Quat{qx, qy, qz, qw}
	jph_body_interface_set_rotation(w.body_interface, body_id, &rot, .Activate)
}

body_get_linear_velocity :: proc(w: ^Physics_World, body_id: JPH_BodyID) -> (x, y, z: f32) {
	vel: JPH_Vec3
	jph_body_interface_get_linear_velocity(w.body_interface, body_id, &vel)
	return vel.x, vel.y, vel.z
}

body_set_linear_velocity :: proc(w: ^Physics_World, body_id: JPH_BodyID, x, y, z: f32) {
	vel := JPH_Vec3{x, y, z}
	jph_body_interface_set_linear_velocity(w.body_interface, body_id, &vel)
}

body_add_force :: proc(w: ^Physics_World, body_id: JPH_BodyID, x, y, z: f32) {
	f := JPH_Vec3{x, y, z}
	jph_body_interface_add_force(w.body_interface, body_id, &f)
}

body_add_impulse :: proc(w: ^Physics_World, body_id: JPH_BodyID, x, y, z: f32) {
	imp := JPH_Vec3{x, y, z}
	jph_body_interface_add_impulse(w.body_interface, body_id, &imp)
}

body_set_motion_type :: proc(w: ^Physics_World, body_id: JPH_BodyID, motion_type: JPH_MotionType) {
	jph_body_interface_set_motion_type(w.body_interface, body_id, motion_type, .Activate)
}

body_is_active :: proc(w: ^Physics_World, body_id: JPH_BodyID) -> bool {
	return jph_body_interface_is_active(w.body_interface, body_id)
}

