#include "com\common.hpp"

#define NET_SUB(num) C_EQ(C_MPD_USER(MFD_IND_COM_SUBPAGE), num)

#define NET_CIRCLE_X (MPD_POS_BUTTON_L_X + 0.1 * MPD_TEXT_WIDTH)
#define NET_CIRCLE_Y (MPD_POS_BUTTON_LR_2_Y + 0.5 * MPD_TEXT_HEIGHT)
#define NET_MEMBER_X (0.5 - 7.5 * MPD_TEXT_WIDTH)
#define NET_REVIEW_X 0.17
#define NET_REVIEW_Y 0.615
#define NET_REPLACE_X (0.5 - 5.8 * MPD_TEXT_WIDTH)
// EDIT's top buttons have two lines each, so their bracket is lower
#define NET_T_LINE_2 (MPD_POS_BUTTON_T_Y + 0.8 * MPD_TEXT_HEIGHT)
#define NET_OWNSHIP_Y 0.112
#define NET_BARRED_T(name, posX, label) class name { \
    MPD_BOX_BAR_T(Bar, posX, MPD_POS_BUTTON_T_Y) \
    MPD_TEXT_C(Label, posX, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC(label)) \
    MPD_TEXT_C(Value, posX, NET_T_LINE_2, MPD_TEXT_STATIC("?")) \
};

// An entry of the SUFFIX page, on one line
#define NET_SUFFIX_L(num, posY) class Cell##num { \
    MPD_TEXT_R(Line1, MPD_POS_BUTTON_L_X, posY, MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SELECTED), num)); \
        COM_BOX_FIT("Com_Box_L", MPD_POS_BUTTON_L_X, posY, posY + MPD_TEXT_HEIGHT, 1) \
    }; \
};
#define NET_SUFFIX_R(num, posY) class Cell##num { \
    MPD_TEXT_L(Line1, MPD_POS_BUTTON_R_X, posY, MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SELECTED), num)); \
        COM_BOX_FIT("Com_Box_R", MPD_POS_BUTTON_R_X, posY, posY + MPD_TEXT_HEIGHT, -1) \
    }; \
};

#include "com\window.hpp"
//B1
MPD_TEXT_C(COM, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("COM"))

class NotDir {
    condition = C_COND(C_NOT(C_OR(NET_SUB(NET_SUB_DIR), NET_SUB(NET_SUB_SUFFIX))));
    //B6
    MPD_ARROW_C(NET, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 3)
    MPD_BOX_TALL_C(NET, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 3)
    MPD_TEXT_C(NET, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("NET"))
};

class DirOrSuffix {
    condition = C_COND(C_OR(NET_SUB(NET_SUB_DIR), NET_SUB(NET_SUB_SUFFIX)));
    //B4
    MPD_ARROW_C(NET, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y, 3)
    MPD_BOX_TALL_C(NET, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y, 3)
    MPD_TEXT_C(NET, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("NET"))
};

class MembersOrSuffix {
    condition = C_COND(C_OR(NET_SUB(NET_SUB_MEMBERS), NET_SUB(NET_SUB_SUFFIX)));
    //T1
    MPD_ARROW_C(NetSuffix, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 6)
    MPD_TEXT_C(NetSuffix, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("SUFFIX"))
};

class Suffix {
    condition = C_COND(NET_SUB(NET_SUB_SUFFIX));
    MPD_BOX_TALL_C(NetSuffix, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 6)
    NET_SUFFIX_L(1, MPD_POS_BUTTON_LR_1_Y)
    NET_SUFFIX_L(2, MPD_POS_BUTTON_LR_2_Y)
    NET_SUFFIX_L(3, MPD_POS_BUTTON_LR_3_Y)
    NET_SUFFIX_L(4, MPD_POS_BUTTON_LR_4_Y)
    NET_SUFFIX_L(5, MPD_POS_BUTTON_LR_5_Y)
    NET_SUFFIX_L(6, MPD_POS_BUTTON_LR_6_Y)
    NET_SUFFIX_R(7, MPD_POS_BUTTON_LR_1_Y)
    NET_SUFFIX_R(8, MPD_POS_BUTTON_LR_2_Y)
    NET_SUFFIX_R(9, MPD_POS_BUTTON_LR_3_Y)
    NET_SUFFIX_R(10, MPD_POS_BUTTON_LR_4_Y)
    NET_SUFFIX_R(11, MPD_POS_BUTTON_LR_5_Y)
    NET_SUFFIX_R(12, MPD_POS_BUTTON_LR_6_Y)
    #include "com\paged.hpp"
    //T4, with a member of the net and a suffix chosen
    class Store {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_TEAM));
        color[] = MPD_COLOUR_WHITE;
        MPD_TEXT_C(STORE, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("STORE"))
    };
};

class MembersOrDir {
    condition = C_COND(C_OR(NET_SUB(NET_SUB_MEMBERS), NET_SUB(NET_SUB_DIR)));
    COM_CELL_L(1, MPD_POS_BUTTON_LR_1_Y)
    COM_CELL_L(2, MPD_POS_BUTTON_LR_2_Y)
    COM_CELL_L(3, MPD_POS_BUTTON_LR_3_Y)
    COM_CELL_L(4, MPD_POS_BUTTON_LR_4_Y)
    COM_CELL_L(5, MPD_POS_BUTTON_LR_5_Y)
    COM_CELL_R(7, MPD_POS_BUTTON_LR_1_Y)
    COM_CELL_R(8, MPD_POS_BUTTON_LR_2_Y)
    COM_CELL_R(9, MPD_POS_BUTTON_LR_3_Y)
    COM_CELL_R(10, MPD_POS_BUTTON_LR_4_Y)
    COM_CELL_R(11, MPD_POS_BUTTON_LR_5_Y)
    #include "com\paged.hpp"
};

class Members {
    condition = C_COND(NET_SUB(NET_SUB_MEMBERS));
    #include "com\callsign.hpp"
    //T2
    MPD_ARROW_C(MBR_DIR, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, 3)
    MPD_TEXT_C(MBR_DIR1, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("MBR"))
    MPD_TEXT_C(MBR_DIR2, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y + MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("DIR"))
    #include "com\tune.hpp"
    //B4, B5
    class Team {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_TEAM));
        MPD_TEXT_C(TEAM, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("TEAM"))
    };
    class Primary {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_PRI));
        MPD_TEXT_C(PRI, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("PRI"))
    };
};

class MembersOrEdit {
    condition = C_COND(C_OR(NET_SUB(NET_SUB_MEMBERS), NET_SUB(NET_SUB_EDIT)));
    //R6
    MPD_ARROW_L(EDIT, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_6_Y, 4)
    MPD_TEXT_L(EDIT, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_6_Y, MPD_TEXT_STATIC("EDIT"))
};

class MembersOrModem {
    condition = C_COND(C_AND(C_MPD_USER(MFD_IND_COM_ASSIGNED), C_OR(NET_SUB(NET_SUB_MEMBERS), NET_SUB(NET_SUB_MODEM))));
    //L6
    MPD_ARROW_R(MODEM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, 5)
    MPD_TEXT_R(MODEM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, MPD_TEXT_STATIC("MODEM"))
};

class Edit {
    condition = C_COND(NET_SUB(NET_SUB_EDIT));
    MPD_BOX_TALL_L(EDIT, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_6_Y, 4)

    //T2, T3
    MPD_TEXT_C(CS_Label, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("C/S>"))
    MPD_TEXT_C(CS, MPD_POS_BUTTON_TB_2_X, NET_T_LINE_2, MPD_TEXT_USER(MFD_TEXT_IND_COM_OWN))
    MPD_TEXT_C(LGBW_Label, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("LGBW>"))
    MPD_TEXT_C(LGBW, MPD_POS_BUTTON_TB_3_X, NET_T_LINE_2, MPD_TEXT_USER(MFD_TEXT_IND_COM_ID))
    //T4 to T6
    NET_BARRED_T(TACFR, MPD_POS_BUTTON_TB_4_X, "TACFR>")
    NET_BARRED_T(TEAM, MPD_POS_BUTTON_TB_5_X, "TEAM>")
    NET_BARRED_T(BCST, MPD_POS_BUTTON_TB_6_X, "BCST>")
    class Ownship {
        type = "line";
        width = 2;
        points[] = {
            {{MPD_POS_BUTTON_TB_2_X - 0.06, 0.006}, 1},
            {{MPD_POS_BUTTON_TB_2_X - 0.06, NET_OWNSHIP_Y}, 1},
            {{MPD_POS_BUTTON_TB_4_X - 3.5 * MPD_TEXT_WIDTH - 0.004, NET_OWNSHIP_Y}, 1}, {},
            {{MPD_POS_BUTTON_TB_4_X + 3.5 * MPD_TEXT_WIDTH + 0.004, NET_OWNSHIP_Y}, 1},
            {{MPD_POS_BUTTON_TB_6_X + 0.06, NET_OWNSHIP_Y}, 1},
            {{MPD_POS_BUTTON_TB_6_X + 0.06, 0.006}, 1}
        };
    };
    MPD_TEXT_PLAIN_C(OwnshipLabel, MPD_POS_BUTTON_TB_4_X, NET_OWNSHIP_Y - 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("OWNSHIP"))

    //L1 to L6
    COM_FIELD_L(UNIT, 1, MPD_POS_BUTTON_LR_1_Y, "UNIT ID>")
    COM_FIELD_L(CALL, 2, MPD_POS_BUTTON_LR_2_Y, "CALL SIGN>")
    COM_FIELD_L(VHF, 3, MPD_POS_BUTTON_LR_3_Y, "VHF FREQ>")
    COM_FIELD_L(UHF, 4, MPD_POS_BUTTON_LR_4_Y, "UHF FREQ>")
    COM_FIELD_L(FM1, 5, MPD_POS_BUTTON_LR_5_Y, "FM1 FREQ>")
    COM_FIELD_L(IDM, 6, MPD_POS_BUTTON_LR_6_Y, "IDM NET")
    class IdmNet {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_ASSIGNED));
        MPD_BOX_R(IDM, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(MPD_POS_BUTTON_LR_6_Y), 1)
    };
    class IdmNone {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_ASSIGNED)));
        MPD_BOX_R(IDM, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(MPD_POS_BUTTON_LR_6_Y), 4)
    };

    //R5
    COM_FIELD_R(FM2, 11, MPD_POS_BUTTON_LR_5_Y, "FM2 FREQ>")

    //R1 to R3
    class Member {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_SELECTED));
        COM_FIELD_R(CALL, 7, MPD_POS_BUTTON_LR_1_Y, "CALL SIGN>")
        class Entered {
            condition = C_COND(C_MPD_USER(MFD_IND_COM_TEAM));
            COM_FIELD_R(ID, 8, MPD_POS_BUTTON_LR_2_Y, "SUBSCRIBER>")
            MPD_TEXT_L(DELETE, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_3_Y, MPD_TEXT_STATIC("DELETE"))
            //The member, in the middle, on one line without a subscriber ID
            MPD_TEXT_PLAIN_R(Name, NET_MEMBER_X, 0.455, MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 16))
            class WithId {
                condition = C_COND(C_MPD_USER(MFD_IND_COM_PRI));
                MPD_TEXT_PLAIN_R(Id, NET_MEMBER_X, 0.455 + MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 17))
                class Outline {
                    type = "line";
                    width = 3;
                    points[] = {
                        MPD_POINTS_BOX("Null", NET_MEMBER_X, 0.455, (15 * MPD_TEXT_WIDTH), (2 * MPD_TEXT_HEIGHT))
                    };
                };
            };
            class WithoutId {
                condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_PRI)));
                class Outline {
                    type = "line";
                    width = 3;
                    points[] = {
                        MPD_POINTS_BOX("Null", NET_MEMBER_X, 0.455, (15 * MPD_TEXT_WIDTH), MPD_TEXT_HEIGHT)
                    };
                };
            };
        };
        class Lines {
            type = "line";
            width = 3;
            points[] = {
                {{0.98, 0.165}, 1},
                {{0.70, 0.165}, 1},
                {{0.70, 0.335 - 3 * MPD_TEXT_HEIGHT}, 1},
                {},
                {{0.70, 0.335 + 3 * MPD_TEXT_HEIGHT}, 1},
                {{0.70, 0.505}, 1},
                {{0.98, 0.505}, 1}
            };
        };
        MPD_TEXT_C(MemberChar1, 0.70, 0.335 - 3 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("M"))
        MPD_TEXT_C(MemberChar2, 0.70, 0.335 - 2 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
        MPD_TEXT_C(MemberChar3, 0.70, 0.335 - 1 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("M"))
        MPD_TEXT_C(MemberChar4, 0.70, 0.335, MPD_TEXT_STATIC("B"))
        MPD_TEXT_C(MemberChar5, 0.70, 0.335 + 1 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
        MPD_TEXT_C(MemberChar6, 0.70, 0.335 + 2 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("R"))
    };
    class Lines {
        type = "line";
        width = 3;
        points[] = {
            {{0.02, 0.165}, 1},
            {{0.30, 0.165}, 1},
            {{0.30, 0.508 - 3 * MPD_TEXT_HEIGHT}, 1},
            {},
            {{0.30, 0.508 + 3 * MPD_TEXT_HEIGHT}, 1},
            {{0.30, 0.852}, 1},
            {{0.02, 0.852}, 1}
        };
    };
    MPD_TEXT_C(PresetChar1, 0.30, 0.508 - 3 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("P"))
    MPD_TEXT_C(PresetChar2, 0.30, 0.508 - 2 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("R"))
    MPD_TEXT_C(PresetChar3, 0.30, 0.508 - 1 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
    MPD_TEXT_C(PresetChar4, 0.30, 0.508, MPD_TEXT_STATIC("S"))
    MPD_TEXT_C(PresetChar5, 0.30, 0.508 + 1 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("E"))
    MPD_TEXT_C(PresetChar6, 0.30, 0.508 + 2 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("T"))
};

class Modem {
    condition = C_COND(NET_SUB(NET_SUB_MODEM));
    MPD_BOX_TALL_R(MODEM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, 5)
    //L1
    COM_BARRED_BOX_L(PROTOCOL, MPD_POS_BUTTON_LR_1_Y, "PROTOCOL", "LONGBOW", 7)
    //L2
    MPD_TEXT_R(AUTO_ACK, MPD_POS_BUTTON_L_X + MPD_TEXT_WIDTH, MPD_POS_BUTTON_LR_2_Y, MPD_TEXT_STATIC("AUTO ACK"))
    class AutoAckOff {
        type = "line";
        width = 3;
        points[] = {COM_CIRCLE(NET_CIRCLE_X, NET_CIRCLE_Y)};
    };
    class AutoAckOn {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_ACK));
        class Dot {
            type = "polygon";
            points[] = {
                {
                    {{NET_CIRCLE_X - 0.010, NET_CIRCLE_Y}, 1},
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y - 0.007}, 1},
                    {{NET_CIRCLE_X + 0.007, NET_CIRCLE_Y - 0.007}, 1},
                    {{NET_CIRCLE_X + 0.010, NET_CIRCLE_Y}, 1}
                },
                {
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y - 0.007}, 1},
                    {{NET_CIRCLE_X, NET_CIRCLE_Y - 0.010}, 1},
                    {{NET_CIRCLE_X + 0.007, NET_CIRCLE_Y - 0.007}, 1},
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y - 0.007}, 1}
                },
                {
                    {{NET_CIRCLE_X - 0.010, NET_CIRCLE_Y}, 1},
                    {{NET_CIRCLE_X + 0.010, NET_CIRCLE_Y}, 1},
                    {{NET_CIRCLE_X + 0.007, NET_CIRCLE_Y + 0.007}, 1},
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y + 0.007}, 1}
                },
                {
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y + 0.007}, 1},
                    {{NET_CIRCLE_X + 0.007, NET_CIRCLE_Y + 0.007}, 1},
                    {{NET_CIRCLE_X, NET_CIRCLE_Y + 0.010}, 1},
                    {{NET_CIRCLE_X - 0.007, NET_CIRCLE_Y + 0.007}, 1}
                }
            };
        };
    };
    class Closed {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_OPTIONS)));
        //L3
        COM_FIELD_L(RETRIES, 3, MPD_POS_BUTTON_LR_3_Y, "RETRIES")
        MPD_BOX_R(RETRIES, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(MPD_POS_BUTTON_LR_3_Y), 1)
        //L4
        COM_BARRED_BOX_L(BAUD, MPD_POS_BUTTON_LR_4_Y, "BAUD RATE", "16000", 5)
    };
    class Retries {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_OPTIONS));
        class Bracket {
            type = "line";
            width = 3;
            points[] = {
                {{0.02, 0.40}, 1},
                {{0.095, 0.40}, 1},
                {{0.095, 0.735}, 1},
                {{0.02, 0.735}, 1}
            };
        };
        MPD_TEXT(Retries_Label, "Null", 0.11, 0.545, align = "right"; MPD_TEXT_STATIC("RETRIES"))
        COM_OPTION_L(1, MPD_POS_BUTTON_LR_3_Y, "2", 1)
        COM_OPTION_L(2, MPD_POS_BUTTON_LR_4_Y, "1", 1)
        COM_OPTION_L(3, MPD_POS_BUTTON_LR_5_Y, "0", 1)
    };
};

class Dir {
    condition = C_COND(NET_SUB(NET_SUB_DIR));
    //L6
    MPD_ARROW_R(MBR_DIR, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(MPD_POS_BUTTON_LR_6_Y), 3)
    COM_BOX_TWO_C(MBR_DIR_Box, (MPD_POS_BUTTON_L_X + 1.5 * MPD_TEXT_WIDTH), COM_CELL_LINE_1(MPD_POS_BUTTON_LR_6_Y), COM_CELL_LINE_2(MPD_POS_BUTTON_LR_6_Y), 3)
    MPD_TEXT_R(MBR_DIR1, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(MPD_POS_BUTTON_LR_6_Y), MPD_TEXT_STATIC("MBR"))
    MPD_TEXT_R(MBR_DIR2, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(MPD_POS_BUTTON_LR_6_Y), MPD_TEXT_STATIC("DIR"))
    class Listing {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_STORE)));
        class Divider {
            type = "line";
            width = 3;
            points[] = {
                {{0.5, 0.175}, 1},
                {{0.5, 0.600}, 1}
            };
        };
        class Chosen {
            condition = C_COND(C_MPD_USER(MFD_IND_COM_TEAM));
            //T5, T6
            class Store {
                color[] = MPD_COLOUR_WHITE;
                MPD_TEXT_C(STORE_REPLACE, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("REPLACE"))
                MPD_TEXT_C(STORE_ADD, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("ADD"))
                class NetFull {
                    condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_PRI)));
                    MPD_BOX_BAR_T(STORE_ADD, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y)
                };
                COM_BRACKET_T(Bracket, (MPD_POS_BUTTON_TB_5_X - 0.085), (MPD_POS_BUTTON_TB_6_X + 0.045), 0.73, "STORE", 5)
            };
            //What is known of the member
            COM_WINDOW_BOX(Review, NET_REVIEW_X, NET_REVIEW_Y, 32, 4)
            MPD_TEXT_PLAIN_R(Review1, NET_REVIEW_X, NET_REVIEW_Y, MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW))
            MPD_TEXT_PLAIN_R(Review2, NET_REVIEW_X, NET_REVIEW_Y + COM_WINDOW_PITCH, MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 1))
            MPD_TEXT_PLAIN_R(Review3, NET_REVIEW_X, NET_REVIEW_Y + 2 * COM_WINDOW_PITCH, MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 2))
            MPD_TEXT_PLAIN_R(Review4, NET_REVIEW_X, NET_REVIEW_Y + 3 * COM_WINDOW_PITCH, MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 3))
        };
        #include "com\search.hpp"
    };
    //A member of the net is chosen for the new one to take the place of
    class Replacing {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_STORE));
        //T5
        MPD_TEXT_C(STORE_REPLACE, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("REPLACE"))
        MPD_BOX_C(STORE_REPLACE, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, 7)
        COM_ABOVE(Replace, "REPLACE")
        COM_WINDOW_BOX(Preset, NET_REPLACE_X, COM_WINDOW_Y, 11.6, 3)
        MPD_TEXT_PLAIN_R(Unit, NET_REPLACE_X, COM_WINDOW_LINE(0), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW))
        MPD_TEXT_PLAIN_R(CallSign, NET_REPLACE_X, COM_WINDOW_LINE(1), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 1))
        MPD_TEXT_PLAIN_R(Name, NET_REPLACE_X, COM_WINDOW_LINE(2), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 2))
        COM_WINDOW_BOX(Member, NET_REPLACE_X, (COM_WINDOW_LINE(3) + 0.028), 11.6, 1)
        MPD_TEXT_PLAIN_R(Id, NET_REPLACE_X, COM_WINDOW_LINE(3) + 0.028, MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 3))
    };
};

#undef NET_SUB
#undef NET_CIRCLE_X
#undef NET_CIRCLE_Y
#undef NET_MEMBER_X
#undef NET_REVIEW_X
#undef NET_REVIEW_Y
#undef NET_REPLACE_X
#undef NET_T_LINE_2
#undef NET_OWNSHIP_Y
#undef NET_BARRED_T
#undef NET_SUFFIX_L
#undef NET_SUFFIX_R
