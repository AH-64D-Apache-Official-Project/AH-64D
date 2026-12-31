// The position lights and strobes, one object for each lamp (fza_light_fnc_lamps)
#define LAMP_COLOUR(r,g,b) class MarkerLights: MarkerLights {class Lamp: Lamp {color[] = {r, g, b};};}

class fza_ah64_lamp: House {
    scope = 1;
    scopeCurator = 0;
    displayName = "";
    model = "\fza_ah64_light\lamp.p3d";
    destrType = "DestructNo";
    featureSize = 50;
    mapSize = 0;
    class MarkerLights {
        class Lamp {
            name = "lamp";
            color[] = {1, 1, 1};
            ambient[] = {0, 0, 0};
            intensity = 75;
            drawLight = 1;
            drawLightSize = 0.5;
            drawLightCenterSize = 0.16;
            activeLight = 0;
            blinking = 0;
            dayLight = 0;
            useFlare = 0;
        };
    };
};
class fza_ah64_lamp_nav_left_dim: fza_ah64_lamp {LAMP_COLOUR(0.8,0,0);};
class fza_ah64_lamp_nav_right_dim: fza_ah64_lamp {LAMP_COLOUR(0,0.8,0);};
class fza_ah64_lamp_nav_tail_dim: fza_ah64_lamp {};
class fza_ah64_lamp_brt: fza_ah64_lamp {
    class MarkerLights: MarkerLights {
        class Lamp: Lamp {
            intensity = 150;
            drawLightSize = 1;
            drawLightCenterSize = 0.32;
        };
    };
};
class fza_ah64_lamp_nav_left_brt: fza_ah64_lamp_brt {LAMP_COLOUR(0.8,0,0);};
class fza_ah64_lamp_nav_right_brt: fza_ah64_lamp_brt {LAMP_COLOUR(0,0.8,0);};
class fza_ah64_lamp_nav_tail_brt: fza_ah64_lamp_brt {};
class fza_ah64_lamp_strobe: fza_ah64_lamp {
    class MarkerLights: MarkerLights {
        class Lamp: Lamp {
            color[] = {1, 0.1, 0.02};
            intensity = 600;
            drawLightCenterSize = 0.1;
            dayLight = 1;
            blinking = 1;
            blinkingPattern[] = {LIGHT_STROBE_ON, LIGHT_STROBE_OFF};
            blinkingPatternGuarantee = 1;
            blinkingStartsOn = 1;
        };
    };
};
class fza_ah64_lamp_strobe_red: fza_ah64_lamp_strobe {};
class fza_ah64_lamp_strobe_white: fza_ah64_lamp_strobe {
    class MarkerLights: MarkerLights {
        class Lamp: Lamp {
            color[] = {1, 0.95, 0.85};
            intensity = 200;
        };
    };
};
