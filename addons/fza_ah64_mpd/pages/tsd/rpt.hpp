// The RPT page: reports sent to, or asked of, the members of the RTS radio's net (fza_mpd_fnc_tsdRptHandleControl,
// fza_mpd_fnc_tsdRptDraw)
#include "..\tsd\common.hpp"

#define RPT_SELECTED(num) C_EQ(C_MPD_USER(MFD_IND_TSD_RPT_REPORT), num)
#define RPT_BUTTON(num, posY, label, chars) class Report##num { \
    MPD_TEXT_BACKING_R(Label, MPD_POS_BUTTON_L_X, posY, chars) \
    MPD_TEXT_R(Label, MPD_POS_BUTTON_L_X, posY, MPD_TEXT_STATIC(label)) \
    class Selected { \
        condition = C_COND(RPT_SELECTED(num)); \
        MPD_BOX_R(Box, MPD_POS_BUTTON_L_X, posY, chars) \
    }; \
};
#define RPT_OPTION(num, posY) class Option##num { \
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_TSD_RPT_OPTION), num)); \
    MPD_BOX_R(Box, MPD_POS_BUTTON_L_X, posY, 3) \
};
// ALL, and OWN or PRI, for a BDA or target report to be sent
#define RPT_PARTS C_AND(C_OR(RPT_SELECTED(1), RPT_SELECTED(2)), C_LESS(C_MPD_USER(MFD_IND_TSD_RPT_QUERY), 0.5))

class vabs {
    //T1
    MPD_ARROW_C(RPT, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 3)
    MPD_BOX_TALL_C(RPT, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, 3)
    MPD_TEXT_C(RPT, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("RPT"))
    //T2
    MPD_ARROW_C(ASE, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, 3)
    MPD_TEXT_C(ASE, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("ASE"))
    //T3
    MPD_ARROW_C(PAN, MPD_POS_BUTTON_TB_3_X-0.025, MPD_POS_BUTTON_T_Y, 3)
    MPD_TEXT_C(PAN, MPD_POS_BUTTON_TB_3_X-0.025, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("PAN"))
    //L1 to L3
    RPT_BUTTON(1, MPD_POS_BUTTON_LR_1_Y, "BDA", 3)
    RPT_BUTTON(2, MPD_POS_BUTTON_LR_2_Y, "TGT", 3)
    RPT_BUTTON(3, MPD_POS_BUTTON_LR_3_Y, "PP", 2)
    //L4, L5
    class Farm {
        condition = C_COND(C_NOT(RPT_PARTS));
        RPT_BUTTON(4, MPD_POS_BUTTON_LR_4_Y, "FARM", 4)
    };
    class Parts {
        condition = C_COND(RPT_PARTS);
        MPD_TEXT_BACKING_R(ALL, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y, 3)
        MPD_TEXT_R(ALL, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y, MPD_TEXT_STATIC("ALL"))
        MPD_TEXT_BACKING_R(ONE, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, 3)
        class Own {
            condition = C_COND(RPT_SELECTED(1));
            MPD_TEXT_R(OWN, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, MPD_TEXT_STATIC("OWN"))
        };
        class Pri {
            condition = C_COND(RPT_SELECTED(2));
            MPD_TEXT_R(PRI, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, MPD_TEXT_STATIC("PRI"))
        };
        RPT_OPTION(1, MPD_POS_BUTTON_LR_4_Y)
        RPT_OPTION(2, MPD_POS_BUTTON_LR_5_Y)
    };
    // The TSD's other buttons, until there is a report to send
    class NoReport {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_TSD_RPT_REPORT), 0.5));
        //T5
        MPD_ARROW_C(COORD, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, 5)
        MPD_TEXT_C(COORD, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("COORD"))
        //T6
        MPD_BOX_BAR_T(UTIL, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y)
        MPD_TEXT_C(UTIL, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("UTIL"))
        #include "components\vabs_right.hpp"
        //B2
        MPD_TEXT_C(REPLY, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.005, MPD_TEXT_STATIC("REPLY"))
        class Auto {
            condition = C_COND(C_MPD_USER(MFD_IND_TSD_RPT_REPLY));
            MPD_TEXT_C(AUTO, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("AUTO"))
            MPD_BOX_C(AUTO, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, 4)
        };
        class Off {
            condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_TSD_RPT_REPLY)));
            MPD_TEXT_C(OFF, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("OFF"))
            MPD_BOX_C(OFF, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, 3)
        };
        //B3-B6: ZN, WPT, RTE, THRT
        #include "components\vabs_bottom.hpp"
    };
    class Report {
        condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_TSD_RPT_REPORT), 0.5));
        //T5, T6, R1 to R6
        #include "..\com\subscribers.hpp"
        //B2, not for targets, which can't be asked for
        class Msg {
            condition = C_COND(C_NOT(RPT_SELECTED(2)));
            MPD_TEXT_C(MSG, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.005, MPD_TEXT_STATIC("MSG"))
            MPD_BOX_C(MSG, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, 4)
            class Send {
                condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_TSD_RPT_QUERY), 0.5));
                MPD_TEXT_C(SEND, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("SEND"))
            };
            class Query {
                condition = C_COND(C_MPD_USER(MFD_IND_TSD_RPT_QUERY));
                MPD_TEXT_C(RQST, MPD_POS_BUTTON_TB_2_X - 0.005, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("RQST"))
            };
        };
        //B3
        MPD_ARROW_C(ZN, MPD_POS_BUTTON_TB_3_X-0.015, MPD_POS_BUTTON_B_Y, 2)
        MPD_TEXT_C(ZN, MPD_POS_BUTTON_TB_3_X-0.015, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("ZN"))
        //B4
        MPD_ARROW_C(ATHS, MPD_POS_BUTTON_TB_4_X+0.015, MPD_POS_BUTTON_B_Y, 4)
        MPD_BOX_BAR_B(ATHS, MPD_POS_BUTTON_TB_4_X+0.015, MPD_POS_BUTTON_B_Y)
        MPD_TEXT_C(ATHS, MPD_POS_BUTTON_TB_4_X+0.015, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("ATHS"))
    };
};
#undef RPT_SELECTED
#undef RPT_BUTTON
#undef RPT_OPTION
#undef RPT_PARTS
