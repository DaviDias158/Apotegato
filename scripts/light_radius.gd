class_name LightRadius
extends RefCounted

## Luz sem nenhuma criatura derrotada.
const BASE := 0.7
## Quanto cada criatura derrotada soma à luz.
const PER_DEFEATED := 0.18
## Teto da luz.
const MAX := 3


## Luz para `defeated` criaturas derrotadas no andar. Número negativo conta como
## zero.
static func for_defeated(defeated: int) -> float:
	return minf(BASE + PER_DEFEATED * maxi(defeated, 0), MAX)
