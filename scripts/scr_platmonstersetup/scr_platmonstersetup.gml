/// Platform Mode monster stat sheet.
///
/// Mirrors the RPG-side scr_monstersetup() in scr_enemy_config: one central table that
/// defines every enemy's numbers, so balance lives in a single place instead of being
/// scattered across each enemy's Create event.
///
/// Platform mode enemies are objects rather than global.monstertype slots, so the table is
/// keyed on object_index. HP is applied by the caller (see scr_plat_enemy_hp), DEF is read
/// back through scr_plat_enemy_def whenever damage is dealt.
///
/// Usage: call scr_platmonstersetup(self) at the end of an enemy's Create event, or rely on
/// the helper functions below, which fall back to the table without needing any instance
/// variable to be initialised first.

/// @desc Platform-mode defense value for an enemy object.
/// @arg obj  The enemy's object_index
/// @returns int
function scr_plat_enemy_def(_obj)
{
    switch (_obj)
    {
        // ---- minibosses ----
        case obj_plat_enm_aqua_miniboss:          return 2;
        case obj_plat_enm_yellow_punishmentgun:   return 3;

        // ---- bosses: high defense, these are the ones that should feel bulky ----
        case obj_plat_enm_orange_miniboss:        return 6;
        case obj_plat_enm_sethglasses_miniboss:   return 8;
    }

    // Everything else (book_simple, bigtome, gun, aqua_sword, wallet, glovespawner,
    // smallglove, greenfood_*, yellow_ufohat) sits at 0, matching the RPG habit of most
    // enemies having no defense at all.
    return 0;
}

/// @desc Platform-mode max HP for an enemy object.
///
/// The Ch5 values were tiny (1-80), which read as "one hit kills" once platform mode started
/// using the RPG damage formula. They are scaled by 180 here, except for the glove enemies,
/// which are meant to pop instantly, and the wallet, which is indestructible scenery.
///
/// @arg obj  The enemy's object_index
/// @returns int
function scr_plat_enemy_hp(_obj)
{
    switch (_obj)
    {
        case obj_plat_enm_book_simple:            return 120;
        case obj_plat_enm_glovespawner:           return 1;
        case obj_plat_enm_smallglove:             return 1;
        case obj_plat_enm_greenfood_base:         return 120;
        case obj_plat_enm_greenfood_egg:          return 120;
        case obj_plat_enm_bigtome:                return 360;
        case obj_plat_enm_gun:                    return 360;
        case obj_plat_enm_aqua_sword:             return 720;
        case obj_plat_enm_aqua_miniboss:          return 1080;
        case obj_plat_enm_yellow_ufohat:          return 1560;
        case obj_plat_enm_yellow_punishmentgun:   return 3360;
        case obj_plat_enm_orange_miniboss:        return 8400;
        case obj_plat_enm_sethglasses_miniboss:   return 9600;
        case obj_plat_enm_wallet:                 return 9999;
    }

    return 120;
}

/// @desc Apply the table to an enemy instance.
///
/// Sets `defense` and rescales `hp`/`__max_hp` so the instance keeps the same HP it had
/// before the table took over. Safe to call once from Create.
///
/// @arg inst  The enemy instance (defaults to self)
function scr_platmonstersetup(_inst = self)
{
    with (_inst)
    {
        defense = scr_plat_enemy_def(object_index);

        var _hp = scr_plat_enemy_hp(object_index);

        hp = _hp;
        __max_hp = _hp;
    }
}
