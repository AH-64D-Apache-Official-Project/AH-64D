// RF HO on the FCR formats, while it is selected: the members the NTS can be handed over to, and SEND
// (fza_mpd_fnc_fcrRfhoDraw). A Draw class of its own after the pages (mpd.hpp), so its black hides the format under it.
// The members are at R1 to R5, then at T5 and T6, in a bracket that grows along the top for those two.
#define RFHO_X 0.875
#define RFHO_TOP_X 0.629
#define RFHO_TOP_Y 0.068
#define RFHO_SIDE_TOP 0.1625
#define RFHO_SIDE_BOTTOM 0.7425
#define RFHO_END_X 0.956
#define RFHO_GAP_TOP 0.34
#define RFHO_GAP_BOTTOM 0.487
#define RFHO_TOP_MEMBERS C_MORE(C_MPD_USER(MFD_IND_SUBS + 5), 0.5)
// The name is given whole: the game does not paste ## into an argument passed on to another macro
#define RFHO_LETTER(name, num, letter) MPD_TEXT_C(name, RFHO_X - 0.009, RFHO_GAP_TOP - 0.003 + (num) * 0.034, MPD_TEXT_STATIC(letter))
class RfhoNotice {
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_FCR_RFHO), 1.5));
    MPD_TEXT_BACKING_R(Notice, 0.5 - 9 * MPD_TEXT_WIDTH, 0.18, 18)
    MPD_TEXT_C(Notice, 0.5, 0.18, MPD_TEXT_USER(MFD_TEXT_IND_FCR_RFHO))
};
// Without a member the button stays, boxed, and closes it again
class RfhoNone {
    condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_SUBS), 0.5));
    class Box {
        type = "line";
        width = 3;
        points[] = {
            {{MPD_POS_BUTTON_R_X - 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.5 * MPD_TEXT_HEIGHT}, 1},
            {{MPD_POS_BUTTON_R_X + MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.5 * MPD_TEXT_HEIGHT}, 1},
            {{MPD_POS_BUTTON_R_X + MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y + 1.5 * MPD_TEXT_HEIGHT}, 1},
            {{MPD_POS_BUTTON_R_X - 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y + 1.5 * MPD_TEXT_HEIGHT}, 1},
            {{MPD_POS_BUTTON_R_X - 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.5 * MPD_TEXT_HEIGHT}, 1}
        };
    };
};
class RfhoMembers {
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_SUBS), 0.5));
    class Black {
        color[] = {0, 0, 0, 1};
        class Side {
            type = "polygon";
            points[] = {MPD_POINTS_BOX_POLY("Null", RFHO_X, 0.1, 1 - RFHO_X, RFHO_SIDE_BOTTOM + 0.01 - 0.1)};
        };
        class Top {
            condition = C_COND(RFHO_TOP_MEMBERS);
            class Shape {
                type = "polygon";
                points[] = {MPD_POINTS_BOX_POLY("Null", RFHO_TOP_X, 0, 1 - RFHO_TOP_X, 0.1)};
            };
        };
    };
    class Lower {
        type = "line";
        width = 3;
        points[] = {
            {{RFHO_X, RFHO_GAP_BOTTOM}, 1},
            {{RFHO_X, RFHO_SIDE_BOTTOM}, 1},
            {{RFHO_END_X, RFHO_SIDE_BOTTOM}, 1}
        };
    };
    class UpperSide {
        condition = C_COND(C_NOT(RFHO_TOP_MEMBERS));
        class Lines {
            type = "line";
            width = 3;
            points[] = {
                {{RFHO_END_X, RFHO_SIDE_TOP}, 1},
                {{RFHO_X, RFHO_SIDE_TOP}, 1},
                {{RFHO_X, RFHO_GAP_TOP}, 1}
            };
        };
    };
    class UpperTop {
        condition = C_COND(RFHO_TOP_MEMBERS);
        class Lines {
            type = "line";
            width = 3;
            points[] = {
                {{RFHO_TOP_X, 0.012}, 1},
                {{RFHO_TOP_X, RFHO_TOP_Y}, 1},
                {{RFHO_X, RFHO_TOP_Y}, 1},
                {{RFHO_X, RFHO_GAP_TOP}, 1}
            };
        };
    };
    RFHO_LETTER(LetterR, 0, "R")
    RFHO_LETTER(LetterF, 1, "F")
    RFHO_LETTER(LetterH, 2, "H")
    RFHO_LETTER(LetterO, 3, "O")
    SUBSCRIBER_R(1, MPD_POS_BUTTON_LR_1_Y)
    SUBSCRIBER_R(2, MPD_POS_BUTTON_LR_2_Y)
    SUBSCRIBER_R(3, MPD_POS_BUTTON_LR_3_Y)
    SUBSCRIBER_R(4, MPD_POS_BUTTON_LR_4_Y)
    SUBSCRIBER_R(5, MPD_POS_BUTTON_LR_5_Y)
    SUBSCRIBER_C(6, MPD_POS_BUTTON_TB_5_X)
    SUBSCRIBER_C(7, MPD_POS_BUTTON_TB_6_X)
    class Send {
        condition = C_COND(C_MPD_USER(MFD_IND_SUBS_SEND));
        MPD_TEXT_BACKING_R(SEND, MPD_POS_BUTTON_R_X - 4 * MPD_TEXT_WIDTH, MPD_POS_BUTTON_LR_6_Y, 4)
        MPD_TEXT_L(SEND, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_6_Y, MPD_TEXT_STATIC("SEND"))
    };
};
#undef RFHO_X
#undef RFHO_TOP_X
#undef RFHO_TOP_Y
#undef RFHO_SIDE_TOP
#undef RFHO_SIDE_BOTTOM
#undef RFHO_END_X
#undef RFHO_GAP_TOP
#undef RFHO_GAP_BOTTOM
#undef RFHO_TOP_MEMBERS
#undef RFHO_LETTER
