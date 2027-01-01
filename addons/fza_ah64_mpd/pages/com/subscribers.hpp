// The members of the IDM radio's net that can be sent to, T5, T6 and R1 to R5, boxed when chosen, and SEND at R6
// (fza_comms_fnc_subscriberDraw, fza_comms_fnc_subscriberControl)
class Subscribers {
    SUBSCRIBER_C(1, MPD_POS_BUTTON_TB_5_X)
    SUBSCRIBER_C(2, MPD_POS_BUTTON_TB_6_X)
    SUBSCRIBER_R(3, MPD_POS_BUTTON_LR_1_Y)
    SUBSCRIBER_R(4, MPD_POS_BUTTON_LR_2_Y)
    SUBSCRIBER_R(5, MPD_POS_BUTTON_LR_3_Y)
    SUBSCRIBER_R(6, MPD_POS_BUTTON_LR_4_Y)
    SUBSCRIBER_R(7, MPD_POS_BUTTON_LR_5_Y)
    class Send {
        condition = C_COND(C_MPD_USER(MFD_IND_SUBS_SEND));
        MPD_TEXT_BACKING_R(SEND, MPD_POS_BUTTON_R_X - 4 * MPD_TEXT_WIDTH, MPD_POS_BUTTON_LR_6_Y, 4)
        MPD_TEXT_L(SEND, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_6_Y, MPD_TEXT_STATIC("SEND"))
    };
};
