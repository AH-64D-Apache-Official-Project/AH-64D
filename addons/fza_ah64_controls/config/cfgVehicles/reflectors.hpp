class Reflectors
{
    class landing_light
    {
        position  = "landing_light_beg";
        direction = "landing_light_end";
        hitpoint  = "landing_light_sel";
        selection = "landing_light_sel";
        color[] = {7000,7500,10000};
        ambient[] = {70,75,100};
        intensity = 100;
        size = 1;
        innerAngle = 15;
        outerAngle = 90;
        coneFadeCoef = 10;
        useFlare = 1;
        flareSize = 10;
        flareMaxDistance = 500;
        daylight = 1; //added
        class Attenuation
        {
            start = 0;
            constant = 0;
            linear = 1;
            quadratic = 1;
            hardLimitStart = 100;
            hardLimitEnd = 200;
        };
    };
    //One for each step of a FLOOD knob, model.cfg shows the one that is lit
    class plt_floodlight_5
    {
        position  = "plt_flood_5_begin";
        direction = "plt_flood_5_end";
        hitpoint  = "plt_flood_5";
        selection = "plt_flood_5";
        color[]={0.306, 0.878, 0.349};
        ambient[] = {0.306, 0.878, 0.349};
        intensity = 25;
        size = 1;
        innerAngle = 30;
        outerAngle = 150;
        coneFadeCoef = 1;
        useFlare = 0;
        flareSize = 0;
        flareMaxDistance = 0;
        dayLight = 1;
        blinking = 0;
        class Attenuation
        {
            start           = 0;
            constant        = 0;
            linear          = 1;
            quadratic       = 2;
            hardLimitStart  = 0.65;
            hardLimitEnd    = 1.9;
        };
    };
    class plt_floodlight_1: plt_floodlight_5
    {
        position  = "plt_flood_1_begin";
        direction = "plt_flood_1_end";
        hitpoint  = "plt_flood_1";
        selection = "plt_flood_1";
        intensity = 1.5;
    };
    class plt_floodlight_2: plt_floodlight_5
    {
        position  = "plt_flood_2_begin";
        direction = "plt_flood_2_end";
        hitpoint  = "plt_flood_2";
        selection = "plt_flood_2";
        intensity = 4;
    };
    class plt_floodlight_3: plt_floodlight_5
    {
        position  = "plt_flood_3_begin";
        direction = "plt_flood_3_end";
        hitpoint  = "plt_flood_3";
        selection = "plt_flood_3";
        intensity = 9;
    };
    class plt_floodlight_4: plt_floodlight_5
    {
        position  = "plt_flood_4_begin";
        direction = "plt_flood_4_end";
        hitpoint  = "plt_flood_4";
        selection = "plt_flood_4";
        intensity = 16;
    };
    class cpg_floodlight_1: plt_floodlight_5
    {
        position  = "cpg_flood_1_begin";
        direction = "cpg_flood_1_end";
        hitpoint  = "cpg_flood_1";
        selection = "cpg_flood_1";
        intensity = 1.5;
    };
    class cpg_floodlight_2: plt_floodlight_5
    {
        position  = "cpg_flood_2_begin";
        direction = "cpg_flood_2_end";
        hitpoint  = "cpg_flood_2";
        selection = "cpg_flood_2";
        intensity = 4;
    };
    class cpg_floodlight_3: plt_floodlight_5
    {
        position  = "cpg_flood_3_begin";
        direction = "cpg_flood_3_end";
        hitpoint  = "cpg_flood_3";
        selection = "cpg_flood_3";
        intensity = 9;
    };
    class cpg_floodlight_4: plt_floodlight_5
    {
        position  = "cpg_flood_4_begin";
        direction = "cpg_flood_4_end";
        hitpoint  = "cpg_flood_4";
        selection = "cpg_flood_4";
        intensity = 16;
    };
    class cpg_floodlight_5: plt_floodlight_5
    {
        position  = "cpg_flood_5_begin";
        direction = "cpg_flood_5_end";
        hitpoint  = "cpg_flood_5";
        selection = "cpg_flood_5";
        intensity = 25;
    };
};
