extends GutTest
## Confere a fórmula da luz: min(0,7 + 0,18 * n; 3).


func test_no_defeated_gives_the_base_light() -> void:
	assert_almost_eq(LightRadius.for_defeated(0), 0.7, 0.0001)


func test_one_defeated_adds_a_step() -> void:
	assert_almost_eq(LightRadius.for_defeated(1), 0.88, 0.0001)


func test_ten_defeated_give_two_and_a_half() -> void:
	assert_almost_eq(LightRadius.for_defeated(10), 2.5, 0.0001)


func test_light_never_passes_the_cap() -> void:
	assert_almost_eq(LightRadius.for_defeated(13), 3.0, 0.0001)
	assert_almost_eq(LightRadius.for_defeated(1000), 3.0, 0.0001)


func test_light_grows_one_step_at_a_time_until_the_cap() -> void:
	var previous := LightRadius.for_defeated(0)
	for n in range(1, 10):
		var current := LightRadius.for_defeated(n)
		assert_almost_eq(current - previous, 0.18, 0.0001, "n = %d" % n)
		previous = current


func test_negative_count_counts_as_zero() -> void:
	assert_almost_eq(LightRadius.for_defeated(-3), 0.7, 0.0001)


func test_constants_match_the_design_numbers() -> void:
	assert_eq(LightRadius.BASE, 0.7)
	assert_eq(LightRadius.PER_DEFEATED, 0.18)
	assert_eq(LightRadius.MAX, 3)
