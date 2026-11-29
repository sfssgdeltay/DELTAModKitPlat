/// Platform Mode damage formula.
///
/// Ported from the RPG-side calculation in obj_heroparent/Other_10:
///
///     damage = round(((battleat * points) / 20) - (monsterdf * 3))
///
/// `points` is the attack cursor's timing precision. A perfect hit scores 150, so the
/// multiplier tops out at 150 / 20 = 7.5, decaying to 7.0, 6.5 ... as the timing slips.
/// Platform mode has no attack cursor, so every hit is treated as a perfect one and the
/// multiplier is pinned at 7.5.
///
/// The two systems stay isolated: this only ever reads global.battleat (the RPG attack
/// stat, which already folds in weapon bonuses via scr_weaponinfo_mine), never writes to
/// it, and never touches global.monsterhp / global.monsterdf.

/// @desc Flat precision multiplier for platform mode (perfect timing).
/// @returns real
function scr_plat_atk_multiplier()
{
    return 7.5;
}

/// @desc Attack stat for a party slot, including equipment bonuses.
///
/// Mirrors obj_battlecontroller's setup line:
///
///     global.battleat[i] = global.at[global.char[i]]
///                        + global.itemat[global.char[i]][0..2]
///
/// global.battleat only exists inside a turn-based battle, so platform mode has to derive
/// the same number here. Note the two-step lookup: the slot index goes through global.char
/// to reach the character's own index -- global.at is keyed by character, not by slot.
///
/// @arg slotIdx  0 = first party slot, 1 = second, ...
/// @returns int
function scr_plat_attack_of(_slotIdx)
{
    if (!variable_global_exists("char") || !is_array(global.char))
        return 10;

    if (_slotIdx >= array_length(global.char))
        return 10;

    var _ci = global.char[_slotIdx];

    if (_ci <= 0)
        return 10;

    var _atk = 0;

    if (variable_global_exists("at") && is_array(global.at))
    {
        if (_ci < array_length(global.at))
            _atk += global.at[_ci];
    }

    // Weapon and both armor slots each contribute their own attack bonus.
    if (variable_global_exists("itemat") && is_array(global.itemat))
    {
        if (_ci < array_length(global.itemat) && is_array(global.itemat[_ci]))
        {
            for (var _i = 0; _i < array_length(global.itemat[_ci]); _i++)
                _atk += global.itemat[_ci][_i];
        }
    }

    if (_atk <= 0)
        return 10;

    return _atk;
}

/// @desc Defense of an enemy instance, from the platform monster table.
/// @arg target  The enemy instance
/// @returns int
function scr_plat_defense_of(_target)
{
    if (!instance_exists(_target))
        return 0;

    if (variable_instance_exists(_target, "defense"))
        return _target.defense;

    return scr_plat_enemy_def(_target.object_index);
}

/// @desc Which party slot is attacking.
///
/// Platform mode has no per-instance character index, so it is derived from the object that
/// owns the hitbox: obj_plat_player is Kris (slot 0), and the followers carry the character
/// name they were given at spawn. Anything unrecognised falls back to slot 0.
///
/// @arg caster  The hitbox owner; may be undefined
/// @returns int
function scr_plat_caster_slot(_caster)
{
    if (!instance_exists(_caster))
        return 0;

    var _obj = _caster.object_index;

    if (_obj == obj_plat_player)
        return 0;

    if (_obj == obj_plat_follower)
    {
        if (variable_instance_exists(_caster, "name"))
        {
            var _nm = string_lower(_caster.name);

            if (_nm == "susie")  return 1;
            if (_nm == "ralsei") return 2;
            if (_nm == "noelle") return 3;
        }
    }

    return 0;
}

/// @desc Compute how much damage a platform-mode attack deals.
/// @arg caster  The attacker; may be undefined
/// @arg target  The enemy instance being hit
/// @returns int (always at least 1)
function scr_plat_compute_damage(_caster, _target)
{
    var _slot = scr_plat_caster_slot(_caster);

    var _atk  = scr_plat_attack_of(_slot);
    var _def  = scr_plat_defense_of(_target);
    var _dmg  = round((_atk * scr_plat_atk_multiplier()) - (_def * 3));

    return max(_dmg, 1);
}

/// @desc Damage this hit should take off an enemy, and remember it for the damage popup.
///
/// Call this from an enemy's get_hurt() in place of the old hard-coded `hp--`. The value is
/// cached on the hitbox so the popup can show exactly what was deducted even when the enemy
/// dies from the blow.
///
/// @arg self    The enemy instance (implicit `self` inside get_hurt)
/// @arg hbx     The hitbox that connected
/// @returns int
function scr_plat_damage_taken(_hbx)
{
    var _target = self;

    // Rude Buster and other friendly bullets carry an explicit damage figure; honour it so
    // those attacks keep their own feel instead of being flattened into the melee formula.
    if (instance_exists(_hbx))
    {
        if (!variable_instance_exists(_hbx, "is_player_hbx") || !_hbx.is_player_hbx)
        {
            if (variable_instance_exists(_hbx, "damage"))
            {
                var _explicit = _hbx.damage;
                if (_explicit > 0)
                {
                    _hbx.last_damage = _explicit;
                    return _explicit;
                }
            }
        }
    }

    var _dmg = scr_plat_compute_damage(_hbx.owner, _target);

    if (instance_exists(_hbx))
        _hbx.last_damage = _dmg;

    return _dmg;
}

/// @desc Reach multiplier for a weapon, used to stretch Kris's slash hitbox.
///
/// 1.0 is the default swing distance. Longer weapons reach further, the dagger is shorter.
/// Only affects how far the swing connects; the swing animation itself is unchanged.
///
/// @arg weapon  DRWeapon value
/// @returns real
function scr_plat_weapon_reach(_weapon)
{
    switch (_weapon)
    {
        case DRWeapon.BlackShard:   return 0.75;   // dagger: short
        case DRWeapon.AquaKnife:    return 0.8;    // dagger: short
        case DRWeapon.WoodBlade:    return 0.9;
        case DRWeapon.WoodBlade2:   return 0.95;
        case DRWeapon.BounceBlade:  return 0.9;

        case DRWeapon.Spookysword:  return 1.05;
        case DRWeapon.Winglade:     return 1.2;

        case DRWeapon.Trefoil:      return 1.3;    // rapier: long thrust
        case DRWeapon.Saber10:      return 1.35;   // cactus needle
        case DRWeapon.MechaSaber:   return 1.4;    // telescoping blade
        case DRWeapon.JingleBlade:  return 1.5;    // lance

        // The Twisted Sword is the prestige blade of the set -- matched to BlackShard on attack
        // but meant to feel far more commanding, so it out-reaches everything else.
        case DRWeapon.TwistedSwd:   return 2.0;
    }

    return 1;
}

/// @desc Show the floating damage number for a platform-mode hit.
///
/// Reuses the RPG damage popup (obj_dmgwriter) so the look matches the turn-based battles,
/// but it only reads the figure cached on the hitbox -- the platform damage system itself
/// stays independent of global.monsterhp.
///
/// @arg hbx  The hitbox that connected (carries last_damage)
/// @arg px   World x to spawn at
/// @arg py   World y to spawn at
function scr_plat_spawn_damage_number(_hbx, _px, _py)
{
    if (!instance_exists(_hbx))
        return;

    if (!variable_instance_exists(_hbx, "last_damage"))
        return;

    var _amount = _hbx.last_damage;

    if (_amount <= 0)
        return;

    var _dm = instance_create_depth(_px, _py - 20, depth - 20, obj_dmgwriter);

    with (_dm)
    {
        damage = _amount;
        type = -1;

        // obj_dmgwriter initialises vspeed/vstart/ystart on the frame where
        // `delaytimer == delay`. delaytimer starts at 0 and is incremented before that test,
        // so delay must be at least 1 -- passing 0 skips the init block and the draw event
        // then reads an uninitialised vstart.
        delay = 1;
    }
}

/// @desc TP cost of Rude Buster in Platform Mode.
///
/// Mirrors the turn-based pricing in scr_spells_config's DRSpell.RudeBuster case: 125 normally,
/// 100 while Susie wields the Devilsknife. Keeping the rule in one place means a weapon change
/// that reprices the spell in battle reprices it here too.
function scr_plat_rudebuster_cost()
{
    var _cost = 125;

    if (global.charweapon[DRCharacter.Susie] == DRWeapon.Devilsknife)
        _cost = 100;

    return _cost;
}

/// @desc Add TP (tension) for a platform-mode hit, expressed as a percentage of the bar.
///
/// Platform mode borrows the RPG tension bar for its TP readout, and that bar works off
/// global.tension / global.maxtension. Writing the raw RPG amount (+4) would barely move a
/// 250-point bar, so the argument here is a percentage and the conversion happens once.
///
/// @arg percent  How much of the full bar to add (e.g. 4 for 4%)
function scr_plat_add_tension(_percent)
{
    if (_percent <= 0)
        return;

    if (!variable_global_exists("tension") || !variable_global_exists("maxtension"))
        return;

    if (global.maxtension <= 0)
        return;

    global.tension = min(global.tension + ((global.maxtension * _percent) / 100), global.maxtension);
}
