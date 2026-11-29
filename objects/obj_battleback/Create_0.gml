siner = 0;
siner2 = 0;
image_alpha = 0;
destroy = 0;
bgtype = 0;
bgspeed = 1;

// GameMaker draws larger depths first (i.e. further back), so the battle backdrop has to be
// placed differently depending on which mode the encounter runs in. The two modes use
// completely different depth scales, and no single value satisfies both.
//
// RPG Mode (room_dw_test)
//   Upstream DELTAModKit leaves this object at its default depth, which instance_create()
//   resolves from global.__objectDepths[182] = 10000. Everything the backdrop should hide
//   uses scr_depth() -- 100000 - (y*10 + sprite_height*10) -- and therefore sits far deeper:
//       enemy markers  -__ien            (in front of the backdrop, as intended)
//       backdrop       10000
//       obj_npc_room   94100             (y=560)
//       obj_mainchara  95820             (y=380)
//       obj_savepoint  97410             (y=240)
//       TILES          1000000
//       BGCOLOR        16777216
//   So the upstream value already hides the NPC, the savepoint and the level tiles in one go.
//   Keep 10000 rather than relying on the object default, because the port sets an explicit
//   depth in the Platform Mode branch below and the two paths should stay symmetric.
//
// Platform Mode (room_plat_lab, obj_platswap.mode == 1)
//   Actors derive their depth from the floortex via scr_plat_depthcast():
//       (1200000 - y_ow_anchor*10) + depthbonus + 200000 - (__depth_offset + __depthgroup)
//   with y_ow_anchor 800, depthbonus 0, offset 0 and group 16 that lands on 1391984, which is
//   far deeper than 10000 -- the RPG value would cover the actor. The backdrop therefore moves
//   behind it instead.
if (instance_exists(obj_platswap) && obj_platswap.mode == 1)
    depth = 1400000;
else
    depth = 10000;
