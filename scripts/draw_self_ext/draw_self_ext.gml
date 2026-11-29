// Ported from DELTARUNE Ch5 scripts\draw_self_ext.
//
// In Ch5 this was a macro. The compiled form took an explicit `undefined` to mean
// "use this instance's own value", so call sites freely write
//     draw_self_ext(undefined, undefined, x - 90, undefined, ...)
// A GML function's default arguments do NOT fill in for an explicitly passed
// `undefined`, so the body below substitutes the instance's own value whenever an
// argument is undefined. This keeps every original call site working unchanged.
function draw_self_ext(arg0 = sprite_index, arg1 = image_index, arg2 = x, arg3 = y, arg4 = image_xscale, arg5 = image_yscale, arg6 = image_angle, arg7 = image_blend, arg8 = image_alpha)
{
    if (arg0 == undefined) arg0 = sprite_index;
    if (arg1 == undefined) arg1 = image_index;
    if (arg2 == undefined) arg2 = x;
    if (arg3 == undefined) arg3 = y;
    if (arg4 == undefined) arg4 = image_xscale;
    if (arg5 == undefined) arg5 = image_yscale;
    if (arg6 == undefined) arg6 = image_angle;
    if (arg7 == undefined) arg7 = image_blend;
    if (arg8 == undefined) arg8 = image_alpha;
    
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
}
