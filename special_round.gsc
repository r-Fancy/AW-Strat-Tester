#include maps\mp\zombies\_util;

main()
{
    replaceFunc(::isspecialround, ::custom_isspecialround);
}

custom_isspecialround(var_0)
{
    if ( getdvar("special_round") == "0" )
        return 0;

    if ( !isdefined( var_0 ) )
        var_0 = level.wavecounter;

    if ( var_0 == level.specialroundnumber )
        return 1;

    return 0;
}
