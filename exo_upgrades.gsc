#include maps\mp\zombies\_terminals;

init()
{
    level thread on_player_connect();
}

on_player_connect()
{
    level endon("game_ended");

    for (;;)
    {
        level waittill("connected", player);
        player thread setup_player_perks();
    }
}

setup_player_perks()
{
    self endon("disconnect");
    level endon("game_ended");

    if (!isdefined(self.perk_spawn_id))
        self.perk_spawn_id = 0;

    self thread perks_on_revive();

    for (;;)
    {
        self waittill("spawned_player");

        self.perk_spawn_id++;
        self thread give_perks_after_delay(5, self.perk_spawn_id);
    }
}

perks_on_revive()
{
    self endon("disconnect");
    level endon("game_ended");

    for (;;)
    {
        self waittill("revive_trigger");
        self thread give_perks_after_delay(0, self.perk_spawn_id);
    }
}

give_perks_after_delay(delay, spawn_id)
{
    self endon("disconnect");
    level endon("game_ended");

    wait delay;

    // Do not apply perks from an old spawn thread.
    if (self.perk_spawn_id != spawn_id || !isalive(self))
        return;

    map = level.getMapName;

    give_perk_if_enabled("exo_suit");
    give_perk_if_enabled("exo_revive");
    give_perk_if_enabled("exo_stabilizer");
    give_perk_if_enabled("exo_slam");
    give_perk_if_enabled("specialty_fastreload");
    give_perk_if_enabled("exo_health");

    if (map == "mp_zombie_ark" || map == "mp_zombie_h2o")
        give_perk_if_enabled("exo_tacticalArmor");
}

// Gives one perk if "perks" is 1 (all perks on), or if its own dvar is 1.
// Otherwise it does nothing.
give_perk_if_enabled(perk)
{
    if (!perk_enabled(perk))
        return;

    perkterminalgive(self, perk);
}

perk_enabled(perk)
{
    if (getDvarInt("perks") == 1)
        return true;

    return getDvarInt(perk) == 1;
}
