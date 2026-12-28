extends RefCounted
## v18: pure battle helpers isolated from UI nodes.

static func alive_count(units: Array) -> int:
	return units.filter(func(u): return int(u.get("cur_hp", 0)) > 0).size()

static func all_dead(units: Array) -> bool:
	return alive_count(units) == 0

static func team_power(team: Array, power_fn: Callable) -> int:
	var total := 0
	for hero in team:
		total += int(power_fn.call(hero))
	return total

static func standard_damage(attack: int, path_bonus: bool, rng_value: int) -> int:
	var damage := int(attack * 1.28) + rng_value
	if path_bonus:
		damage = int(damage * 1.18)
	return maxi(1, damage)
