scr_depth();
image_speed = 0;

if (global.darkzone) scr_darksize(id);

walk = 0;
fun = 0;
follow = 1;
runmove = 0;
dir = 0;
walkbuffer = 0;
walktimer = 0;
slided = 0;
specialed = 0;
init_clothes = false;
blushtimer = 0;
shadow_force_off = false;
name = "susie";
target = 12;
sprite_init = false;
usprite = spr_susieu_dark;
dsprite = spr_susied_dark;
rsprite = spr_susier_dark;
lsprite = spr_susiel_dark;
slidesprite = spr_susied_dark;
climbsprite = spr_susie_climb;
timebetweenwalkframes = 10
characterslot = 0
depthbonus = 5
parent = obj_mainchara;
pd = parent.dsprite;
pr = parent.rsprite;
pl = parent.lsprite;
pu = parent.usprite;

maxtarget = max(12 * array_length(global.char), 72)

for (i = 0; i < maxtarget; i += 1) {
    remx[i] = parent.x;
    remy[i] = parent.y;
    facing[i] = global.facing;
    sliding[i] = 0;
    special[i] = 0;
}

depth = parent.depth + 5;
mywidth = sprite_width;
myheight = sprite_height;
xoffset = 0;
yoffset = 0;
init = false;
forget = 0;
ignoredepth = 0;
halign = 6;
valign = 16;
facingcodeoverride = -1

// === Platform Mode ===
// Ch5's obj_platswap calls initialize() on this object when leaving Platform Mode
// (objects/obj_platswap/Step_0.gml). Ch5 defines it in Create_0 as a per-character setup
// routine, but that version also picks Ch5-only sprites and calls helpers this port does
// not have (spr_*_walk_*_unhappy, spr_noelle_walk_*, reflection_offset, selfshadow_override).
// This is a localised equivalent covering what the modkit's caterpillar actually consumes:
// Draw_0 exits unless init is set, and Step_2 positions the character from halign/valign.
initialize = function()
{
    ignoredepth = 0;
    init = 1;

    if (name == "susie")
    {
        halign = (global.darkzone == 0) ? 3 : 6;
        valign = (global.darkzone == 0) ? 6 : 16;
    }
    else if (name == "ralsei")
    {
        halign = 2;
        valign = 12;
    }
    else if (name == "noelle")
    {
        halign = (global.darkzone == 0) ? 2 : 4;
        valign = (global.darkzone == 0) ? 9 : 18;
    }
};

