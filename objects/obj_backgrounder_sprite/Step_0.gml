// Pick which horizontal slice of the backdrop to show.
//
// The room is much wider than the image, so the slice is chosen by how far the camera has
// travelled through the room. At ss = 1 the mapping spans the whole image: at the room's
// left edge the image's left edge shows, and at the right edge its right edge shows.
//
// Vertical placement is fixed in the world -- cameray() is not used, so the backdrop does
// not track the view vertically.
var _cam_x   = camerax();
var _cam_w   = camera_get_view_width(view_camera[0]);
var _span    = max(1, room_width - _cam_w);
var _src_max = max(0, sprite_get_width(sprite_index) - _cam_w);

src_x = clamp((_cam_x / _span) * _src_max * ss, 0, _src_max);

// Fixed height, authored per room.
//
// Anchoring to the room's bottom edge (y = room_height - sprite_height) put the image at
// 480, which sat too low. This constant is the tuned position instead; it is deliberately
// independent of cameray() so the backdrop never moves vertically with the view.
y = 440;
