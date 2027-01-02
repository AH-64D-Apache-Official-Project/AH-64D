MPD_TEXT_C(TSD, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("TSD"))

MPD_ARROW_C(FARM, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_B_Y, 4)
MPD_TEXT_C(FARM,  MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("FARM"))

MPD_ARROW_C(WPTHZ, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 5)
MPD_TEXT_C(WPTHZ,  MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("WPTHZ"))

MPD_ARROW_C(CTRLM, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, 5)
MPD_TEXT_C(CTRLM,  MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("CTRLM"))

MPD_ARROW_C(LINE, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, 4)
MPD_TEXT_C(LINE,  MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("LINE"))

MPD_ARROW_C(AREA, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, 4)
MPD_TEXT_C(AREA,  MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("AREA"))

MPD_ARROW_C(COORD, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, 5)
MPD_TEXT_C(COORD,  MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("COORD"))

MPD_ARROW_C(SHOT, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, 5)
MPD_TEXT_C(SHOT,  MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("SHOT"))


// Not on FARM, which has one page
class Paging {
    condition = C_COND(C_NOT(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 7)));
    MPD_TEXT_C(SRCHTEXT, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.01, MPD_TEXT_STATIC("SRCH>"))
    MPD_TEXT_C(SRCHICON, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("?"))

    MPD_TEXT_C(PAGE, ((MPD_POS_BUTTON_TB_2_X + MPD_POS_BUTTON_TB_3_X)/2), MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.01, MPD_TEXT_STATIC("PAGE"))
    MPD_TEXT_C(PAGE_NUMB, ((MPD_POS_BUTTON_TB_2_X + MPD_POS_BUTTON_TB_3_X)/2), MPD_POS_BUTTON_B_Y, MPD_TEXT_USER(MFD_TEXT_COORD_PAGENUM))
    MPD_BOLD_PAGE_SCROLL

    class lines {
        type = "line";
        width = 3;
        points[] = {
            {{0.278, 0.966}, 1},//left scroll arrow
            {{0.302, 0.951}, 1},
            {{0.308, 0.951}, 1},
            {{0.308, 0.959}, 1},
            {{0.326, 0.959}, 1},
            {{0.326, 0.975}, 1},
            {{0.308, 0.975}, 1},
            {{0.308, 0.983}, 1},
            {{0.302, 0.983}, 1},
            {{0.278, 0.966}, 1},
            {},
            {{0.502, 0.966}, 1},//right scroll arrow
            {{0.478, 0.951}, 1},
            {{0.472, 0.951}, 1},
            {{0.472, 0.959}, 1},
            {{0.454, 0.959}, 1},
            {{0.454, 0.975}, 1},
            {{0.472, 0.975}, 1},
            {{0.472, 0.983}, 1},
            {{0.478, 0.983}, 1},
            {{0.502, 0.966}, 1},
            {},
        };
    };
};

class CoordPageTextlines {

    MPD_TEXT_C(CPTL0,  0.5, MPD_POS_BUTTON_TB_1_X - 0.04      ,   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_0))
    MPD_TEXT_C(CPTL1,  0.5, MPD_POS_BUTTON_TB_1_X             ,   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_1))
    MPD_TEXT_C(CPTL2,  0.5, MPD_POS_BUTTON_TB_1_X + 0.04      ,   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_2))
    MPD_TEXT_C(CPTL3,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 2),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_3))
    MPD_TEXT_C(CPTL4,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 3),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_4))
    MPD_TEXT_C(CPTL5,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 4),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_5))
    MPD_TEXT_C(CPTL6,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 5),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_6))
    MPD_TEXT_C(CPTL7,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 6),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_7))
    MPD_TEXT_C(CPTL8,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 7),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_8))
    MPD_TEXT_C(CPTL9,  0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 8),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_9))
    MPD_TEXT_C(CPTL10, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 9),   MPD_TEXT_USER(MFD_TEXT_COORD_LINE_10))
    MPD_TEXT_C(CPTL11, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 10),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_11))
    MPD_TEXT_C(CPTL12, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 11),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_12))
    MPD_TEXT_C(CPTL13, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 12),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_13))
    MPD_TEXT_C(CPTL14, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 13),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_14))
    MPD_TEXT_C(CPTL15, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 14),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_15))
    MPD_TEXT_C(CPTL16, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 15),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_16))
    MPD_TEXT_C(CPTL17, 0.5, MPD_POS_BUTTON_TB_1_X + (0.04 * 16),  MPD_TEXT_USER(MFD_TEXT_COORD_LINE_17))
};

class PageSelect {
    class WPTHZ {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 1));
        MPD_BOX_TALL_C(WPTHZBOX, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 5)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("WAYPOINTS AND HAZARDS"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 10.75), 0.09, (21.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
        
    };
    class CTRLM {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 2));
        MPD_BOX_TALL_C(WPTHZBOX, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, 5)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("CONTROL MEASURES"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 8.25), 0.09, (16.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
    };
    class line {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 3));
        MPD_BOX_TALL_C(LINEBOX, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, 4)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("BOUNDARY AND PHASE LINES"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 12.25), 0.09, (24.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
    };
    class area {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 4));
        MPD_BOX_TALL_C(AREABOX, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, 4)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("ENGAGEMENT AREAS"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 8.25), 0.09, (16.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
    };
    class coord {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 5));
        MPD_BOX_TALL_C(COORD, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, 5)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("TARGETS AND THREATS"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 9.75), 0.09, (19.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
    };
    class shotat {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 6));
        MPD_BOX_TALL_C(SHOT, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, 4)

        MPD_TEXT_C(TARGETSANDTHREATS, 0.5, 0.09, MPD_TEXT_STATIC("SHOT AT"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 3.75), 0.09, (7.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };

        class deleteSelect {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_SHOTDEL), 1));

            MPD_TEXT_R(DELYES,  MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_2_Y, MPD_TEXT_STATIC("YES"))
            MPD_TEXT_R(DELNO,  MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_3_Y, MPD_TEXT_STATIC("NO"))
            
            
            class lines {
                type  = "line";
                width = 3;
                points[] = {
                    {{0.010, 0.250},1},
                    {{0.100, 0.250},1},
                    {{0.100, 0.280},1}, {},
                    {{0.100, 0.520},1},
                    {{0.100, 0.550},1},
                    {{0.010, 0.550},1}
                };
            };
            MPD_MASK_V_R(CoordDelete, 0.1, MPD_POS_BUTTON_LR_2_Y - 0.9 * MPD_TEXT_HEIGHT, MPD_POS_BUTTON_LR_2_Y + 3.6 * MPD_TEXT_HEIGHT)
            MPD_TEXT_R(TYPE_01, 0.1, MPD_POS_BUTTON_LR_2_Y - 0.9 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("D"))
            MPD_TEXT_R(TYPE_02, 0.1, MPD_POS_BUTTON_LR_2_Y, MPD_TEXT_STATIC("E"))
            MPD_TEXT_R(TYPE_03, 0.1, MPD_POS_BUTTON_LR_2_Y + 0.9 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("L"))
            MPD_TEXT_R(TYPE_04, 0.1, MPD_POS_BUTTON_LR_2_Y + 1.8 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
            MPD_TEXT_R(TYPE_05, 0.1, MPD_POS_BUTTON_LR_2_Y + 2.7 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("T"))
            MPD_TEXT_R(TYPE_06, 0.1, MPD_POS_BUTTON_LR_2_Y + 3.6 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
        };
        class deleteNotSelect {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_SHOTDEL), 0));

            MPD_TEXT_R(DEL,  MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_3_Y, MPD_TEXT_STATIC("DEL"))
        };
        
    };
    class farm {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_TYPE), 7));
        MPD_BOX_TALL_C(FARM, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_B_Y, 4)

        MPD_TEXT_C(FARM_TITLE, 0.5, 0.09, MPD_TEXT_STATIC("FUEL/AMMUNITION/ROCKETS/MISSILES REPORTS"))
        class lines {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - MPD_TEXT_WIDTH * 20.25), 0.09, (40.5 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
            };
        };
        // B6, TYPE: what of the reports is shown
#define FARM_SHOWS(num) C_EQ(C_MPD_USER(MFD_IND_COORD_FARM_TYPE), num)
#define FARM_OPTION(num, posY, label, chars) class Option##num { \
    MPD_TEXT_L(Label, MPD_POS_BUTTON_R_X, posY, MPD_TEXT_STATIC(label)) \
    class Selected { \
        condition = C_COND(FARM_SHOWS(num)); \
        MPD_BOX_L(Box, MPD_POS_BUTTON_R_X, posY, chars) \
    }; \
};
        // The columns' headings underlined, from and to these characters of the line (fza_mpd_fnc_pageCOORDDraw)
#define FARM_LINE(fromChar, toChar) {{0.5 + (fromChar - 19) * MPD_TEXT_WIDTH, 0.212}, 1}, {{0.5 + (toChar - 19) * MPD_TEXT_WIDTH, 0.212}, 1}, {}
        class TypeClosed {
            condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_COORD_FARM_OPEN), 0.5));
            class HeadingsBasic {
                condition = C_COND(FARM_SHOWS(1));
                class Lines {
                    type = "line";
                    width = 2;
                    points[] = {
                        FARM_LINE(1, 4),
                        FARM_LINE(8, 12),
                        FARM_LINE(16, 20),
                        FARM_LINE(22, 25),
                        FARM_LINE(26, 29),
                        FARM_LINE(30, 32),
                        FARM_LINE(33, 36)
                    };
                };
            };
            class HeadingsPp {
                condition = C_COND(FARM_SHOWS(2));
                class Lines {
                    type = "line";
                    width = 2;
                    points[] = {
                        FARM_LINE(1, 4),
                        FARM_LINE(8, 12),
                        FARM_LINE(16, 32),
                        FARM_LINE(35, 38)
                    };
                };
            };
            class HeadingsExpen {
                condition = C_COND(FARM_SHOWS(3));
                class Lines {
                    type = "line";
                    width = 2;
                    points[] = {
                        FARM_LINE(1, 4),
                        FARM_LINE(8, 12),
                        FARM_LINE(16, 21),
                        FARM_LINE(22, 27),
                        FARM_LINE(28, 33)
                    };
                };
            };
            class HeadingsMsl {
                condition = C_COND(FARM_SHOWS(4));
                class Lines {
                    type = "line";
                    width = 2;
                    points[] = {
                        FARM_LINE(1, 4),
                        FARM_LINE(8, 12),
                        FARM_LINE(16, 19),
                        FARM_LINE(20, 22),
                        FARM_LINE(23, 27),
                        FARM_LINE(28, 32),
                        FARM_LINE(33, 38)
                    };
                };
            };
            MPD_TEXT_C(FARM_TYPE_LABEL, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.005, MPD_TEXT_STATIC("TYPE"))
            MPD_TEXT_C(FARM_TYPE, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_USER(MFD_TEXT_COORD_FARM_TYPE))
            class Five {
                condition = C_COND(C_OR(FARM_SHOWS(1), FARM_SHOWS(3)));
                MPD_BOX_C(FARM_TYPE, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 5)
            };
            class Two {
                condition = C_COND(FARM_SHOWS(2));
                MPD_BOX_C(FARM_TYPE, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 2)
            };
            class Three {
                condition = C_COND(FARM_SHOWS(4));
                MPD_BOX_C(FARM_TYPE, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 3)
            };
        };
        class TypeOpen {
            condition = C_COND(C_MPD_USER(MFD_IND_COORD_FARM_OPEN));
            FARM_OPTION(2, MPD_POS_BUTTON_LR_4_Y, "PP", 2)
            FARM_OPTION(3, MPD_POS_BUTTON_LR_5_Y, "EXPEN", 5)
            FARM_OPTION(4, MPD_POS_BUTTON_LR_6_Y, "MSL", 3)
            MPD_TEXT_C(FARM_BASIC, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("BASIC"))
            class Basic {
                condition = C_COND(FARM_SHOWS(1));
                MPD_BOX_C(FARM_BASIC, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 5)
            };
            class Bracket {
                type = "line";
                width = 3;
                points[] = {
                    {{0.98, 0.505}, 1},
                    {{0.835, 0.505}, 1},
                    {{0.835, 0.610}, 1}, {},
                    {{0.835, 0.765}, 1},
                    {{0.835, 0.900}, 1},
                    {{0.745, 0.900}, 1},
                    {{0.745, 0.985}, 1}
                };
            };
            MPD_TEXT_C(TYPE_1, 0.835, 0.610, MPD_TEXT_STATIC("T"))
            MPD_TEXT_C(TYPE_2, 0.835, 0.610 + 0.8 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("Y"))
            MPD_TEXT_C(TYPE_3, 0.835, 0.610 + 1.6 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("P"))
            MPD_TEXT_C(TYPE_4, 0.835, 0.610 + 2.4 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
        };
#undef FARM_SHOWS
#undef FARM_OPTION
#undef FARM_LINE
    };
};

class pointSelect {
    class point1 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 1));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_1_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
    class point2 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 2));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_2_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
    class point3 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 3));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_3_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
    class point4 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 4));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_4_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
    class point5 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 5));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_5_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
    class point6 {
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COORD_PAGE_POINT), 6));
            class box {
            type="line";
            width=3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - (35 * MPD_TEXT_WIDTH / 2)), (MPD_POS_BUTTON_TB_6_X - MPD_TEXT_HEIGHT), (38 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT * 3)
            };
        };
    };
};
