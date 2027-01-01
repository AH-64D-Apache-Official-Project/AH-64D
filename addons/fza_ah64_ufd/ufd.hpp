#include "headers\ufd_macros.hpp"

color[] = {0.74, 0.85, 0, 1};
helmetMountedDisplay = 0;
borderBottom=0;
borderLeft=0;
borderRight=0;
borderTop=0;
font="fza_ticketing";
helmetDown[] = {0,-0.075,0};
helmetPosition[] = {-0.0375,0.0375,0.1};
helmetRight[] = {0.075,0,0};
class material
{
    ambient[]   = { 1, 1, 1, 1 };
    diffuse[]   = { 1, 1, 1, 1 };
    emissive[]  = { 30, 30, 30, 1 };
};
class Bones {};
// HUD-Elements definitions
class Draw
{
    class UFDElements {
        condition = "user0";
        class Line0
        {
            type = "text";
            source = "userText";
            sourceIndex = 0;
            sourceScale = 1;
            scale=1;
            align="right";
            pos[] = {{0, 0}, 1};
            right[] = {{UFD_CHAR_WIDTH_VEC, 0}, 1};
            down[] = {{0, 1/10}, 1};
        };

        UFD_LINE(1);
        UFD_LINE(2);
        UFD_LINE(3);
        UFD_LINE(4);
        UFD_LINE(5);
        UFD_LINE(6);
        UFD_LINE(7);
        UFD_LINE(8);
        UFD_RADIO_MARKS(5,user25);
        UFD_RADIO_MARKS(6,user26);
        UFD_RADIO_MARKS(7,user27);
        UFD_RADIO_MARKS(8,user28);
        UFD_IDM_MARKS(5,1,user29);
        UFD_IDM_MARKS(6,2,user29);
        UFD_IDM_MARKS(7,3,user29);
        UFD_IDM_MARKS(8,4,user29);
        // user0 is 1 while the UFD boots and 2 once the bottom row has loaded
        class Row9
        {
            condition = "user0>1";
            class Line9
            {
                type = "text";
                source = "static";
                text = "        XP 1200 B NORM            L";
                scale=1;
                align="right";
                pos[] = {{0, 9*UFD_CHAR_HEIGHT}, 1};
                right[] = {{UFD_CHAR_WIDTH_VEC, 9*UFD_CHAR_HEIGHT}, 1};
                down[] = {{0, 10*UFD_CHAR_HEIGHT}, 1};
            };
            class Fuel : Line9
            {
                source = "userText";
                sourceIndex = 10;
                sourceScale = 1;
            };
            class Time : Line9
            {
                source = "time";
                text = "%H:%M:%S";
                pos[] = {{25*UFD_CHAR_WIDTH, 9*UFD_CHAR_HEIGHT}, 1};
                right[] = {{25*UFD_CHAR_WIDTH + UFD_CHAR_WIDTH_VEC, 9*UFD_CHAR_HEIGHT}, 1};
                down[] = {{25*UFD_CHAR_WIDTH, 10*UFD_CHAR_HEIGHT}, 1};
            };
        };
    };
};
