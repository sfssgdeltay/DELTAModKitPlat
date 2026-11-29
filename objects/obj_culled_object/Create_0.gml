// Ported from DELTARUNE Ch5 objects/obj_culled_object/Create_0.gml
// NOTE: obj_culling_manager / obj_culling_manager are NOT part of this port yet
// (culling is a pure rendering optimisation; performs_culling_checks defaults to false,
// so every instance falls through to the normal draw path). The instance_exists guard
// keeps this safe until the culling system is ported.

performs_culling_checks = false;
cull_buffer_left = -4;
cull_buffer_right = -4;
cull_buffer_top = -4;
cull_buffer_bottom = -4;
cull_buffer = 0;
is_culled = false;
