class tsdRoot {
    #include "..\tsd\common.hpp"
    #include "components\info_boxes.hpp"

    class vabs {
        #include "components\vabs_top.hpp"
        #include "components\vabs_right.hpp"
        #include "components\vabs_bottom.hpp"
        //T4
        MPD_TEXT_C(PP, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC(" PP"))
        MPD_BOX_BAR_T(PP, MPD_POS_BUTTON_TB_4_X+0.0075, MPD_POS_BUTTON_T_Y)

        //R6, ACQ: drawn after the page, in mpd.hpp

        //L1
        MPD_ARROW_R(ADF, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y, 3)
        MPD_BOX_BAR_R(ADF, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y)
        MPD_TEXT_R(ADF,  MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y, MPD_TEXT_STATIC("ADF"))
        //L4, while there is a received message to store
        class Rec {
            condition = C_COND(C_MPD_USER(MFD_IND_TSD_ROOT_REC));
            MPD_TEXT_BACKING_R(REC, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y, 3)
            color[] = MPD_COLOUR_WHITE;
            MPD_TEXT_R(REC, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y, MPD_TEXT_STATIC("REC"))
        };
        //L5, while the radar jammer is on: boxed in OPER, inverse video while warming up
        class Jam {
            condition = C_COND(C_AND(C_MORE(C_MPD_USER(MFD_IND_TSD_ROOT_RJAM), ASE_RJAM_STATE_OFF), C_LESS(C_MPD_USER(MFD_IND_TSD_ROOT_RJAM), ASE_RJAM_STATE_WARM_STBY)));
            MPD_TEXT_BACKING_R(JAM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, 3)
            MPD_TEXT_R(JAM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, MPD_TEXT_STATIC("JAM"))
            class JamOper {
                condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_TSD_ROOT_RJAM), ASE_RJAM_STATE_OPER));
                MPD_BOX_R(JAM, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, 3)
            };
        };
        class JamWarm {
            condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_TSD_ROOT_RJAM), ASE_RJAM_STATE_OPER));
            MPD_BOX_INV_R(JAM_INV, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, 3)
            color[] = {0,0,0,1};
            class text_color {
                MPD_TEXT_R(JAM_INV, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, MPD_TEXT_STATIC("JAM"))
            };
        };
        //L6
        MPD_ARROW_R(SHOW, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, 4)
        MPD_TEXT_BACKING_R(SHOW, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, 4)
        MPD_TEXT_R(SHOW,  MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_6_Y, MPD_TEXT_STATIC("SHOW"))

        class vabs_ScaleHide_CAQ {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_TSD_OPEN_POPOUT), 0));
            //R4, boxed while choosing a point or FCR target as the acquisition source
            MPD_TEXT_L(CAQ, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_4_Y, MPD_TEXT_STATIC("CAQ"))
            class CAQ_Box {
                condition = C_COND(C_MPD_USER(MFD_IND_TSD_CAQ));
                MPD_BOX_L(CAQ, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_4_Y, 3)
            };
        };
    };
};
