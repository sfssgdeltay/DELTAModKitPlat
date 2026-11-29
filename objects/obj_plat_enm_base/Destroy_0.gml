// Coins are dropped in Alarm 2, not here: by the time this runs the alarm has already
// pushed hp up to 999 to keep the corpse alive through the death animation, so an
// "hp <= 0" test would be false and the drop would silently never happen.
//
// The flower parent did its cleanup here (petal death, spawner teardown); a non-flower
// enemy has none of that, so there is nothing else to do on destroy.
