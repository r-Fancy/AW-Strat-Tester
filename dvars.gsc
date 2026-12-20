main() {
    //settings.gsc
    setdvar("g_useholdtime", 0);
    
    //exo_upgrades.gsc
    common_scripts\utility::create_dvar("perks", 1);
    common_scripts\utility::create_dvar("exo_suit", 0);
    common_scripts\utility::create_dvar("exo_revive", 0);
    common_scripts\utility::create_dvar("exo_stabilizer", 0);
    common_scripts\utility::create_dvar("exo_slam", 0);
    common_scripts\utility::create_dvar("specialty_fastreload", 0);
    common_scripts\utility::create_dvar("exo_health", 0);
    common_scripts\utility::create_dvar("exo_tacticalArmor", 0);

    //ark_breaches.gsc
    common_scripts\utility::create_dvar("breach", 0);

    //box_move.gsc
    common_scripts\utility::create_dvar("move_box", 0);

    //brg_toxic_zones.gsc
    common_scripts\utility::create_dvar("toxic_round", 0);

    //doors.gsc
    //I might not do it for this one because else i will have to
    //change the script a lil more than I want, I will see if it 
    //does what i wanna do then i maybe do it.

    //give_drops
    common_scripts\utility::create_dvar("drop_type", "ammo");
    common_scripts\utility::create_dvar("drop_request", 0);

    //hud.gsc
    common_scripts\utility::create_dvar("zombie_hud", 0);
    common_scripts\utility::create_dvar("velocity_hud", 0);
    common_scripts\utility::create_dvar("zone_hud", 0);
    common_scripts\utility::create_dvar("sph_hud", 0);

    //infinite_ammo.gsc
    common_scripts\utility::create_dvar("infinite_ammo", 0);

    //loadout.gsc
    //This could look better
    common_scripts\utility::create_dvar("loadout", 1);
    common_scripts\utility::create_dvar("weapons", "mp11 rhino");
    common_scripts\utility::create_dvar("lvl", 15);
    common_scripts\utility::create_dvar("lethal", "contact");
    common_scripts\utility::create_dvar("tactical", "distraction");
    common_scripts\utility::create_dvar("killstreak", "camouflage");

    //power.gsc
    //same as doors

    //special_round.gsc
    common_scripts\utility::create_dvar("special_round", 0);

    //delay.gsc
    common_scripts\utility::create_dvar("delay", 30);

    //start_round.gsc
    common_scripts\utility::create_dvar("round", 64);

    //supply drops
    common_scripts\utility::create_dvar("supply_drops", 0);
}