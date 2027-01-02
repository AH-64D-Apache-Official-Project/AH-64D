// On the two directories: B5 and B6, and over the window what a search found
#define COM_SEARCH_TEXT(num) class Entered##num { \
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SEARCH), num)); \
    MPD_BOX_INV_C(Back, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, num) \
};
//B6
MPD_TEXT_C(SRCH, MPD_POS_BUTTON_TB_6_X, COM_B_LINE_1, MPD_TEXT_STATIC("SRCH>"))
class NotSearching {
    condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_COM_SEARCH), 0.5));
    MPD_TEXT_C(SRCH_Value, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("?"))
};
class Searching {
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_COM_SEARCH), 0.5));
    COM_SEARCH_TEXT(1)
    COM_SEARCH_TEXT(2)
    COM_SEARCH_TEXT(3)
    COM_SEARCH_TEXT(4)
    COM_SEARCH_TEXT(5)
    COM_SEARCH_TEXT(6)
    class Entered {
        color[] = {0, 0, 0, 1};
        MPD_TEXT_PLAIN_C(Value, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_USER(MFD_TEXT_IND_COM_SEARCH))
    };
    //B5
    MPD_TEXT_C(ABORT, MPD_POS_BUTTON_TB_5_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("ABORT"))
    class Found {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_NO_MATCH)));
        color[] = MPD_COLOUR_WHITE;
        COM_ABOVE(Results, "RESULTS")
        class ResultsBox {
            type = "line";
            width = 3;
            points[] = {
                MPD_POINTS_BOX("Null", (0.5 - 3.7 * MPD_TEXT_WIDTH), (COM_ABOVE_Y + 0.0095), (7.4 * MPD_TEXT_WIDTH), 0.026)
            };
        };
    };
};
class NoMatch {
    condition = C_COND(C_MPD_USER(MFD_IND_COM_NO_MATCH));
    color[] = MPD_COLOUR_WHITE;
    MPD_TEXT_PLAIN_C(NoMatch, MPD_POS_BUTTON_TB_6_X, 0.865, MPD_TEXT_STATIC("NO MATCH"))
};
#undef COM_SEARCH_TEXT
