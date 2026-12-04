// A round cooking off in the barrel (fza_cannon_fnc_cookOff): the bang, then the mechanism breaking, heard inside or out
class CfgSounds {
    class fza_cannon_cookOff_1 {
        name = "";
        sound[] = {"\fza_ah64_cannon\data\explosions\close_distance_1.ogg", 2, 1, 800};
        titles[] = {};
    };
    class fza_cannon_cookOff_2: fza_cannon_cookOff_1 {
        sound[] = {"\fza_ah64_cannon\data\explosions\close_distance_2.ogg", 2, 1, 800};
    };
    class fza_cannon_cookOff_3: fza_cannon_cookOff_1 {
        sound[] = {"\fza_ah64_cannon\data\explosions\close_distance_3.ogg", 2, 1, 800};
    };
    class fza_cannon_cookOff_4: fza_cannon_cookOff_1 {
        sound[] = {"\fza_ah64_cannon\data\explosions\close_distance_4.ogg", 2, 1, 800};
    };
    class fza_cannon_cookOffMetalInt_1: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_int_1.wss", 1.5, 1, 50};
    };
    class fza_cannon_cookOffMetalInt_2: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_int_2.wss", 1.5, 1, 50};
    };
    class fza_cannon_cookOffMetalInt_3: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_int_3.wss", 1.5, 1, 50};
    };
    class fza_cannon_cookOffMetalExt_1: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_ext_1.wss", 1.5, 1, 200};
    };
    class fza_cannon_cookOffMetalExt_2: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_ext_2.wss", 1.5, 1, 200};
    };
    class fza_cannon_cookOffMetalExt_3: fza_cannon_cookOff_1 {
        sound[] = {"\A3\Sounds_F\vehicles\crashes\helis\Heli_coll_default_ext_3.wss", 1.5, 1, 200};
    };
};
