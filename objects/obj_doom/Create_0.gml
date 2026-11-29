// Ported from DELTARUNE Ch5 objects\obj_doom\Create_0.gml.
// The base project's obj_doom has no Create event, so this Ch5-only field was absent and
// obj_plat_game's pause loop raised "not set before reading" when querying it.
// Ch5 default: doom timers DO respect Platform Mode pausing.
respects_platmode = true;
