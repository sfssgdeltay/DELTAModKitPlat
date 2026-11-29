// Snow backdrop for this room.
//
// obj_backgrounder_sprite pins itself to the view horizontally and picks the slice of the
// image from how far the camera has travelled through the room (see its Step_0). ss = 1
// makes that span the whole image, so the room's left edge shows the image's left edge and
// the right edge shows its right edge.
//
// y is a world position: the backdrop stays at a fixed height and never moves vertically.
// Step_0 lifts it 40px above whatever value is set here.
//
// depth 1500000 puts it behind the tile layer (500), the floortex pair (1000000) and the
// battle backdrop, so it reads as distance rather than scenery.
sprite_index = spr_snow_background;
ss = 1;
xstart = 0;
x = 0;
y = 560;
depth = 1500000;
