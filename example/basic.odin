package main

import physics ".."
import "core:fmt"

main :: proc() {
	world := physics.world_init()
	defer physics.world_shutdown(&world)

	floor := physics.make_box_shape(50, 1, 50)
	defer physics.jph_shape_destroy(floor)
	physics.body_add(&world, floor, 0, -1, 0, 0, 0, 0, 1, .Static)

	box := physics.make_box_shape(0.5, 0.5, 0.5)
	defer physics.jph_shape_destroy(box)
	box_id := physics.body_add(&world, box, 0, 5, 0, 0, 0, 0, 1, .Dynamic)

	for i in 0 ..< 120 {
		physics.world_update(&world, 1.0 / 60.0)

		if i % 30 == 0 {
			x, y, z := physics.body_get_position(&world, box_id)
			fmt.printf("tick %3d — box position: %.3f %.3f %.3f\n", i, x, y, z)
		}
	}

	fmt.println("Done.")
}

