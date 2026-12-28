extends RefCounted
## v18: save migration isolated from UI. Never writes on load.

static func migrate(data: Dictionary, version: int) -> Dictionary:
	var out := data.duplicate(true)
	out["version"] = version
	out["coins"] = maxi(0, int(out.get("coins", 180)))
	out["tickets"] = maxi(0, int(out.get("tickets", 5)))
	out["stage"] = maxi(1, int(out.get("stage", 1)))
	var class_map := {"wind": "leader", "fire": "blade", "water": "healer", "lightning": "shadow", "earth": "guardian"}
	var cls := str(out.get("main_class", "leader"))
	out["main_class"] = str(class_map.get(cls, cls))
	if out["main_class"] not in ["leader", "blade", "ranger", "shadow", "healer", "guardian"]:
		out["main_class"] = "leader"
	return out

static func write_config(path: String, sections: Dictionary) -> bool:
	var cfg := ConfigFile.new()
	for section in sections.keys():
		var values: Dictionary = sections[section]
		for key in values.keys():
			cfg.set_value(str(section), str(key), values[key])
	return cfg.save(path) == OK
