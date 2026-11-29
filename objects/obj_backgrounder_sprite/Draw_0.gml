// Draw pinned to the view horizontally, at a fixed height in the world.
//
// The image is wider than the viewport, so a slice of it is drawn: src_x (set in Step_0)
// chooses which part shows, and the slice is placed at the left edge of the view so it
// does not slide away as the camera moves. Vertically the instance stays where the room
// put it, which is why y is used directly instead of cameray().
if (!sprite_exists(sprite_index))
    exit;

var _cam_x = camerax();
var _cam_w = camera_get_view_width(view_camera[0]);
var _sw    = sprite_get_width(sprite_index);
var _sh    = sprite_get_height(sprite_index);

var _part_w = min(_cam_w, _sw - src_x);

if (_part_w <= 0)
    exit;

draw_sprite_part_ext(
    sprite_index, 0,
    floor(src_x), 0, floor(_part_w), _sh,
    _cam_x, y,
    1, 1, c_white, image_alpha
);
