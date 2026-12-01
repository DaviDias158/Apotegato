class_name LightRadius
extends RefCounted

## Light with no defeated creatures.
const BASE := 0.7
## How much each defeated creature adds to the light.
const PER_DEFEATED := 0.18
## Max light.
const MAX := 3


## Light for defeated creatures on the floor. A negative number counts as zero.
static func for_defeated(defeated: int) -> float:
	return minf(BASE + PER_DEFEATED * maxi(defeated, 0), MAX)
