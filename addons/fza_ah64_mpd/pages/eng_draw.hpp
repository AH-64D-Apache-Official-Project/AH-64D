///////////////// T ///////////////
MPD_ARROW_C(FLT, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, 3)
MPD_TEXT_C(FLT, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("FLT"))

MPD_ARROW_C(FUEL, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, 4)
MPD_TEXT_C(FUEL, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("FUEL"))

MPD_ARROW_C(PERF, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, 4)
MPD_TEXT_C(PERF, MPD_POS_BUTTON_TB_4_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("PERF"))

MPD_ARROW_C(UTIL, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, 4)
MPD_TEXT_C(UTIL, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("UTIL"))

///////////////// R ///////////////
//R6, ACQ: drawn after the page, in mpd.hpp

///////////////// B ///////////////
MPD_BOX_C(ENG, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_B_Y, 3)
MPD_TEXT_C(ENG, MPD_POS_BUTTON_TB_1_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("ENG"))

MPD_ARROW_C(SYS, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_B_Y, 3)
MPD_BOX_BAR_B(SYS, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_B_Y)
MPD_TEXT_C(SYS, MPD_POS_BUTTON_TB_2_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("SYS"))

MPD_ARROW_C(ETF, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_B_Y, 3)
MPD_BOX_BAR_B(ETF, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_B_Y)
MPD_TEXT_C(ETF, MPD_POS_BUTTON_TB_3_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("ETF"))

MPD_ARROW_C(WCA, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, 3)
MPD_TEXT_C(WCA, MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC("WCA"))

MPD_TEXT_C(TORQUETAPE_LABEL, 0.115, 0.07, MPD_TEXT_STATIC("TORQUE %"))
MPD_TEXT_C(TGT_LABEL, 0.33, 0.07, MPD_TEXT_STATIC("TGT *C"))
MPD_TEXT_C(NP_1_LABEL, 0.49, 0.07, MPD_TEXT_STATIC("NP %"))
MPD_TEXT_C(NR_LABEL, 0.58, 0.07, MPD_TEXT_STATIC("NR %"))
MPD_TEXT_C(NP_2_LABEL, 0.67, 0.07, MPD_TEXT_STATIC("NP %"))

#define ENG_TAPE_HEIGHT 0.43
#define ENG_TAPE_BOTTOM_Y (0.07+MPD_TEXT_HEIGHT+ENG_TAPE_HEIGHT)
#define ENG_TAPE_HALF_WIDTH 0.015
#define ENG_TAPE_MEDIUM_HALF_WIDTH 0.025
#define ENG_TAPE_CHEVRON_MEDIUM_HEIGHT 0.015
#define ENG_TAPE_LARGE_HALF_WIDTH 0.035
#define ENG_TAPE_XLARGE_HALF_WIDTH 0.04
#define ENG_TAPE_CHEVRON_XLARGE_HEIGHT 0.024

#define ENG_TAPE_TORQUE_1_X 0.065
#define ENG_TAPE_TORQUE_2_X 0.165
#define ENG_TAPE_TGT_1_X (0.33-0.05)
#define ENG_TAPE_TGT_2_X (0.33+0.05)
#define ENG_TAPE_NP_1_X 0.49
#define ENG_TAPE_NP_2_X 0.67
#define ENG_TAPE_NR_X 0.58

#define ENG_SIDE_DATA_X 0.85

#define ENG_SIDE_DATA_1_X 0.78
#define ENG_SIDE_DATA_2_X 0.92

//A timer takes the place of the engine number under its column. atInd is 0 for no timer, 1 or 2 for that engine's, 3 for both.
#define ENG_TIMER_LABELS(name, atInd, x1, x2, posY) \
    class name##_Label_1 {\
        condition = C_COND(C_OR(C_LESS(C_USER(atInd), 0.5), C_EQ(C_USER(atInd), 2)));\
        MPD_TEXT_C(Label, x1, posY, MPD_TEXT_STATIC("1"))\
    };\
    class name##_Label_2 {\
        condition = C_COND(C_LESS(C_USER(atInd), 1.5));\
        MPD_TEXT_C(Label, x2, posY, MPD_TEXT_STATIC("2"))\
    };

//One timer for both engines: under the engine over its limit, or centred between the two when both are
#define ENG_SHARED_TIMER(name, atInd, textInd, x1, x2, posY) \
    ENG_TIMER_LABELS(name, atInd, x1, x2, posY)\
    class name##_Timer_1 {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};\
        condition = C_COND(C_EQ(C_USER(atInd), 1));\
        MPD_TEXT_C(Timer, x1, posY, MPD_TEXT_USER(textInd))\
    };\
    class name##_Timer_2 {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};\
        condition = C_COND(C_EQ(C_USER(atInd), 2));\
        MPD_TEXT_C(Timer, x2, posY, MPD_TEXT_USER(textInd))\
    };\
    class name##_Timer_Both {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};\
        condition = C_COND(C_MORE(C_USER(atInd), 2.5));\
        MPD_TEXT_C(Timer, ((x1 + x2) / 2), posY, MPD_TEXT_USER(textInd))\
    };

//A timer for each engine, each under its own column
#define ENG_OWN_TIMERS(name, atInd, text1, text2, x1, x2, posY) \
    ENG_TIMER_LABELS(name, atInd, x1, x2, posY)\
    class name##_Timer_1 {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};\
        condition = C_COND(C_OR(C_EQ(C_USER(atInd), 1), C_MORE(C_USER(atInd), 2.5)));\
        MPD_TEXT_C(Timer, x1, posY, MPD_TEXT_USER(text1))\
    };\
    class name##_Timer_2 {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};\
        condition = C_COND(C_MORE(C_USER(atInd), 1.5));\
        MPD_TEXT_C(Timer, x2, posY, MPD_TEXT_USER(text2))\
    };

ENG_SHARED_TIMER(Torque, MFD_IND_ENG_TORQUE_TIMER_AT, MFD_TEXT_IND_ENG_TORQUE_TIMER, ENG_TAPE_TORQUE_1_X, ENG_TAPE_TORQUE_2_X, ENG_TAPE_BOTTOM_Y)
ENG_SHARED_TIMER(Tgt, MFD_IND_ENG_TGT_TIMER_AT, MFD_TEXT_IND_ENG_TGT_TIMER, ENG_TAPE_TGT_1_X, ENG_TAPE_TGT_2_X, ENG_TAPE_BOTTOM_Y)
ENG_OWN_TIMERS(Np, MFD_IND_ENG_NP_TIMER_AT, MFD_TEXT_IND_ENG_NP_TIMER_1, MFD_TEXT_IND_ENG_NP_TIMER_2, ENG_TAPE_NP_1_X, ENG_TAPE_NP_2_X, ENG_TAPE_BOTTOM_Y)


#define ENG_TAPE_RECT(middleX, halfWidth, startPct, bone) \
    {\
        { {middleX - halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { {middleX + halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX + halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX - halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1}\
    }

#define ENG_TAPE_CHEVRON(middleX, halfWidth, chevronHeight, startPct, bone) \
    {\
        { {middleX - halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT + chevronHeight}, 1},\
        { {middleX, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX - halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT + chevronHeight}, 1}\
    },\
    {\
        { {middleX + halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT + chevronHeight}, 1},\
        { {middleX, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT}, 1},\
        { bone, {middleX + halfWidth, ENG_TAPE_BOTTOM_Y - startPct * ENG_TAPE_HEIGHT + chevronHeight}, 1}\
    }


#define ENG_DIGIT_Y (ENG_TAPE_BOTTOM_Y - 0.7 * ENG_TAPE_HEIGHT)

//The readout sits in a window, so the tape passing behind it doesn't hide it
#define ENG_TAPE_READOUT(posX, textInd)\
    class Window {\
        color[] = {0,0,0,1};\
        class Box {\
            type = "polygon";\
            points[] = {{\
                {{posX - 1.5 * MPD_TEXT_WIDTH - 0.004, ENG_DIGIT_Y + 0.004}, 1},\
                {{posX + 1.5 * MPD_TEXT_WIDTH + 0.004, ENG_DIGIT_Y + 0.004}, 1},\
                {{posX + 1.5 * MPD_TEXT_WIDTH + 0.004, ENG_DIGIT_Y + MPD_TEXT_HEIGHT - 0.004}, 1},\
                {{posX - 1.5 * MPD_TEXT_WIDTH - 0.004, ENG_DIGIT_Y + MPD_TEXT_HEIGHT - 0.004}, 1}\
            }};\
        };\
    };\
    MPD_TEXT_C(Digit, posX, ENG_DIGIT_Y, MPD_TEXT_USER(textInd))

//name is the tape's bones, Eng_<name>_Zone_1 to 3. It stays the first argument everywhere: Arma's
//preprocessor keeps the space before a later argument, and ## then fails to join it.
//Segment starts match the tape's bones in eng_bones.hpp.

//Narrow below 100%, medium to 115%, large above
#define ENG_TORQUE_TAPE(name, posX, textInd)\
    class Tapes {\
        type = "polygon";\
        points[] = {\
            ENG_TAPE_RECT(posX, ENG_TAPE_HALF_WIDTH, 0, CONCAT_3(Eng_,name,_Zone_1)),\
            ENG_TAPE_RECT(posX, ENG_TAPE_MEDIUM_HALF_WIDTH, 0.6, CONCAT_3(Eng_,name,_Zone_2)),\
            ENG_TAPE_RECT(posX, ENG_TAPE_LARGE_HALF_WIDTH, 0.75, CONCAT_3(Eng_,name,_Zone_3))\
        };\
    };\
    ENG_TAPE_READOUT(posX, textInd)

//Narrow below 810, medium above
#define ENG_TGT_TAPE(name, posX, textInd)\
    class Tapes {\
        type = "polygon";\
        points[] = {\
            ENG_TAPE_RECT(posX, ENG_TAPE_HALF_WIDTH, 0, CONCAT_3(Eng_,name,_Zone_1) COMMA 1 COMMA CONCAT_3(Eng_,name,_Zone_2)),\
            ENG_TAPE_RECT(posX, ENG_TAPE_MEDIUM_HALF_WIDTH, 0.6, CONCAT_3(Eng_,name,_Zone_3))\
        };\
    };\
    ENG_TAPE_READOUT(posX, textInd)

#define ENG_NP_TAPE(num, posX, textX, textInd)\
    class Tapes {\
        type = "polygon";\
        points[] = {\
            ENG_TAPE_RECT(posX, ENG_TAPE_HALF_WIDTH, 0, CONCAT_3(Eng_Np_,num,_Zone_1) COMMA 1 COMMA CONCAT_3(Eng_Np_,num,_Zone_2)),\
            ENG_TAPE_CHEVRON(posX, ENG_TAPE_MEDIUM_HALF_WIDTH, ENG_TAPE_CHEVRON_MEDIUM_HEIGHT, 0.75, CONCAT_3(Eng_Np_,num,_Zone_3) COMMA 1 COMMA CONCAT_3(Eng_Np_,num,_Zone_4))\
        };\
    };\
    MPD_TEXT_C(Digit, textX, 0.35+MPD_TEXT_HEIGHT, MPD_TEXT_USER(textInd))

#define ENG_NR_TAPE\
    class Tapes {\
        type = "polygon";\
        points[] = {\
            ENG_TAPE_CHEVRON(ENG_TAPE_NR_X, ENG_TAPE_XLARGE_HALF_WIDTH, -ENG_TAPE_CHEVRON_XLARGE_HEIGHT, 0, "Eng_Nr_Zone_1"),\
            ENG_TAPE_RECT(ENG_TAPE_NR_X, ENG_TAPE_HALF_WIDTH, 0.4, "Eng_Nr_Zone_2"),\
            ENG_TAPE_RECT(ENG_TAPE_NR_X, ENG_TAPE_HALF_WIDTH, 0.7, "Eng_Nr_Zone_3"),\
            ENG_TAPE_CHEVRON(ENG_TAPE_NR_X, ENG_TAPE_MEDIUM_HALF_WIDTH, ENG_TAPE_CHEVRON_MEDIUM_HEIGHT, 0.75, "Eng_Nr_Zone_4"),\
            ENG_TAPE_CHEVRON(ENG_TAPE_NR_X, ENG_TAPE_XLARGE_HALF_WIDTH, ENG_TAPE_CHEVRON_XLARGE_HEIGHT, 0.9, "Eng_Nr_Zone_5")\
        };\
    };\
    MPD_TEXT_C(Digit, ENG_TAPE_NR_X, ENG_TAPE_BOTTOM_Y - 0.7 * ENG_TAPE_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_ENG_NR))

//Colour by the range the page script works out: 0 green, 1 yellow, 2 red. Ng also takes 3, red and boxed.
//The readout is the text textInd at textX, textY, bold in yellow and red.
#define ENG_RANGE_COLOUR(name, rangeInd, textX, textY, textInd, config) \
    class name##_Green {\
        condition = C_COND(C_LESS(C_MPD_USER(rangeInd), 0.5));\
        config\
    };\
    class name##_Yellow {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_EQ(C_MPD_USER(rangeInd), 1));\
        config\
        MPD_STRONG_C(Digit, textX, textY, MPD_TEXT_USER(textInd))\
    };\
    class name##_Red {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*user" + str (MFD_IND_MONO) + "*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_MORE(C_MPD_USER(rangeInd), 1.5));\
        config\
        MPD_STRONG_C(Digit, textX, textY, MPD_TEXT_USER(textInd))\
    };

#define COLOR_R_G_Y_R(name, value, del1, del2, del3, textX, textY, textInd, config) \
    class name##_Red {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*user" + str (MFD_IND_MONO) + "*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_LESS(C_MPD_USER(value), del1));\
        config\
        MPD_STRONG_C(Digit, textX, textY, MPD_TEXT_USER(textInd))\
    };\
    class name##_Green {\
        condition = C_COND(C_AND(C_MORE(C_MPD_USER(value), del1-0.1), C_LESS(C_MPD_USER(value), del2+0.1)));\
        config\
    };\
    class name##_Yellow {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_AND(C_MORE(C_MPD_USER(value), del2-0.1), C_LESS(C_MPD_USER(value), del3+0.1)));\
        config\
        MPD_STRONG_C(Digit, textX, textY, MPD_TEXT_USER(textInd))\
    };\
    class name##_Red2 {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*user" + str (MFD_IND_MONO) + "*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_MORE(C_MPD_USER(value), del3));\
        config\
        MPD_STRONG_C(Digit, textX, textY, MPD_TEXT_USER(textInd))\
    };

ENG_RANGE_COLOUR(Torque_1, MFD_IND_ENG_TORQUE_RANGE_1, ENG_TAPE_TORQUE_1_X, ENG_DIGIT_Y, MFD_TEXT_IND_ENG_TORQUE_1, ENG_TORQUE_TAPE(Torque_1, ENG_TAPE_TORQUE_1_X, MFD_TEXT_IND_ENG_TORQUE_1))
ENG_RANGE_COLOUR(Torque_2, MFD_IND_ENG_TORQUE_RANGE_2, ENG_TAPE_TORQUE_2_X, ENG_DIGIT_Y, MFD_TEXT_IND_ENG_TORQUE_2, ENG_TORQUE_TAPE(Torque_2, ENG_TAPE_TORQUE_2_X, MFD_TEXT_IND_ENG_TORQUE_2))
ENG_RANGE_COLOUR(Tgt_1, MFD_IND_ENG_TGT_RANGE_1, ENG_TAPE_TGT_1_X, ENG_DIGIT_Y, MFD_TEXT_IND_ENG_TGT_1, ENG_TGT_TAPE(Tgt_1, ENG_TAPE_TGT_1_X, MFD_TEXT_IND_ENG_TGT_1))
ENG_RANGE_COLOUR(Tgt_2, MFD_IND_ENG_TGT_RANGE_2, ENG_TAPE_TGT_2_X, ENG_DIGIT_Y, MFD_TEXT_IND_ENG_TGT_2, ENG_TGT_TAPE(Tgt_2, ENG_TAPE_TGT_2_X, MFD_TEXT_IND_ENG_TGT_2))
ENG_RANGE_COLOUR(Np_1, MFD_IND_ENG_NP_RANGE_1, ENG_SIDE_DATA_1_X, 0.35+MPD_TEXT_HEIGHT, MFD_TEXT_IND_ENG_NP_1, ENG_NP_TAPE(1, ENG_TAPE_NP_1_X, ENG_SIDE_DATA_1_X, MFD_TEXT_IND_ENG_NP_1))
ENG_RANGE_COLOUR(Np_2, MFD_IND_ENG_NP_RANGE_2, ENG_SIDE_DATA_2_X, 0.35+MPD_TEXT_HEIGHT, MFD_TEXT_IND_ENG_NP_2, ENG_NP_TAPE(2, ENG_TAPE_NP_2_X, ENG_SIDE_DATA_2_X, MFD_TEXT_IND_ENG_NP_2))
COLOR_R_G_Y_R(Nr,     MFD_IND_ENG_NR, 95, 105, 110, ENG_TAPE_NR_X, ENG_DIGIT_Y, MFD_TEXT_IND_ENG_NR, ENG_NR_TAPE)

class StarterBox {
    condition = C_COND(C_MPD_USER(MFD_IND_ENG_START));
    class StarterBox {
        type = "line";
        width = 3;
        points[] = {
            MPD_POINTS_BOX("Null", 0.72, 0.45, 0.26, (5*MPD_TEXT_HEIGHT))
        };
    };
    MPD_TEXT_C(NG_SIDE_START, ENG_SIDE_DATA_X, 0.45+4*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("START"))
}

class StarterEng1 {
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_ENG_START), 1));
    color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};
    MPD_TEXT_C(NP_SIDE_ENG_1_STARTER, ENG_SIDE_DATA_1_X, 0.45+3*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("ON"))
};

class StarterEng2 {
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_ENG_START), 2));
    color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};
    MPD_TEXT_C(NG_SIDE_ENG_2_STARTER, ENG_SIDE_DATA_2_X, 0.45+3*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("ON"))
};

MPD_TEXT_C(NP_SIDE_LABEL, ENG_SIDE_DATA_X, 0.35, MPD_TEXT_STATIC("Np %"))
MPD_TEXT_C(NG_SIDE_LABEL, ENG_SIDE_DATA_X, 0.45, MPD_TEXT_STATIC("NG %"))
ENG_RANGE_COLOUR(Ng_1, MFD_IND_ENG_NG_RANGE_1, ENG_SIDE_DATA_1_X, 0.45+MPD_TEXT_HEIGHT, MFD_TEXT_IND_ENG_NG_1, MPD_TEXT_C(NP_SIDE_NG_1, ENG_SIDE_DATA_1_X, 0.45+MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_ENG_NG_1)))
ENG_RANGE_COLOUR(Ng_2, MFD_IND_ENG_NG_RANGE_2, ENG_SIDE_DATA_2_X, 0.45+MPD_TEXT_HEIGHT, MFD_TEXT_IND_ENG_NG_2, MPD_TEXT_C(NG_SIDE_NG_2, ENG_SIDE_DATA_2_X, 0.45+MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_ENG_NG_2)))

//Boxed at or below minimum Ng
#define ENG_NG_LOW_BOX(name, rangeInd, posX) \
    class name##_Low_Box {\
        color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*user" + str (MFD_IND_MONO) + "*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};\
        condition = C_COND(C_MORE(C_MPD_USER(rangeInd), 2.5));\
        MPD_BOX_C(name, posX, 0.45+MPD_TEXT_HEIGHT, 5)\
    };

ENG_NG_LOW_BOX(Ng_1, MFD_IND_ENG_NG_RANGE_1, ENG_SIDE_DATA_1_X)
ENG_NG_LOW_BOX(Ng_2, MFD_IND_ENG_NG_RANGE_2, ENG_SIDE_DATA_2_X)
ENG_SHARED_TIMER(Ng, MFD_IND_ENG_NG_TIMER_AT, MFD_TEXT_IND_ENG_NG_TIMER, ENG_SIDE_DATA_1_X, ENG_SIDE_DATA_2_X, 0.45+2*MPD_TEXT_HEIGHT)


#define ENG_HYDRAULICS_X 0.48
#define ENG_HYDRAULICS_Y 0.64
#define ENG_OIL_PSI_X 0.20
#define ENG_OIL_PSI_Y 0.64

#define LIMITS_DIAMOND(bone, posX, posY) \
    {\
        {bone, {posX, posY-0.01}, 1},\
        {bone, {posX+0.01, posY}, 1},\
        {bone, {posX, posY+0.01}, 1},\
        {bone, {posX-0.01, posY}, 1}\
    }

class Limits_Red {
    color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*user" + str (MFD_IND_MONO) + "*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};

    class Lines {
        type = "line";
        width = 12;
        points[] = {
            {"Eng_Torque_Limit_Zone_1", 1, "Eng_Torque_Limit_Zone_2", 1, "Eng_Torque_Limit_Zone_3", {0.115 - 0.095, ENG_TAPE_BOTTOM_Y}, 1},
            {"Eng_Torque_Limit_Zone_1", 1, "Eng_Torque_Limit_Zone_2", 1, "Eng_Torque_Limit_Zone_3", {0.115 + 0.095, ENG_TAPE_BOTTOM_Y}, 1}, {},
            {"Eng_Tgt_Limit_Zone_1", 1, "Eng_Tgt_Limit_Zone_2", 1, "Eng_Tgt_Limit_Zone_3", {0.33 - 0.095, ENG_TAPE_BOTTOM_Y}, 1},
            {"Eng_Tgt_Limit_Zone_1", 1, "Eng_Tgt_Limit_Zone_2", 1, "Eng_Tgt_Limit_Zone_3", {0.33 + 0.095, ENG_TAPE_BOTTOM_Y}, 1}, {},
            {{ENG_TAPE_NR_X - ENG_TAPE_XLARGE_HALF_WIDTH, ENG_TAPE_BOTTOM_Y - 0.9 * ENG_TAPE_HEIGHT + ENG_TAPE_CHEVRON_XLARGE_HEIGHT}, 1},
            {{ENG_TAPE_NR_X, ENG_TAPE_BOTTOM_Y - 0.9 * ENG_TAPE_HEIGHT}, 1},
            {{ENG_TAPE_NR_X + ENG_TAPE_XLARGE_HALF_WIDTH, ENG_TAPE_BOTTOM_Y - 0.9 * ENG_TAPE_HEIGHT + ENG_TAPE_CHEVRON_XLARGE_HEIGHT}, 1}
        };
    };

    class Polygons {
        type = "polygon";
        points[] = {
            LIMITS_DIAMOND("Eng_Torque_Limit_Zone_1" COMMA 1 COMMA "Eng_Torque_Limit_Zone_2" COMMA 1 COMMA "Eng_Torque_Limit_Zone_3", 0.115, ENG_TAPE_BOTTOM_Y),
            LIMITS_DIAMOND("Eng_Tgt_Limit_Zone_1" COMMA 1 COMMA "Eng_Tgt_Limit_Zone_2" COMMA 1 COMMA "Eng_Tgt_Limit_Zone_3", 0.33, ENG_TAPE_BOTTOM_Y),
            LIMITS_DIAMOND(Null, ENG_TAPE_NR_X - 0.055, ENG_TAPE_BOTTOM_Y - 0.9 * ENG_TAPE_HEIGHT),
            LIMITS_DIAMOND(Null, ENG_TAPE_NR_X + 0.055, ENG_TAPE_BOTTOM_Y - 0.9 * ENG_TAPE_HEIGHT)
        };
    };
};

class AirFormatOnly { //<-- This box should ONLY display when there are active warnings or cautions, it DOES NOT display advisories
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_ENG_MODE), 3));
    class WCA_Box{
        type = "line";
        width = 3;
        points[] = {
            //Center lines
            {{0.496, 0.6}, 1}, {{0.496, 0.6 + 6*MPD_TEXT_HEIGHT}, 1}, {},
            {{0.504, 0.6}, 1}, {{0.504, 0.6 + 6*MPD_TEXT_HEIGHT}, 1}, {},
            //Curved box
            MPD_POINTS_BOX("Null", (0.05), 0.60, (0.9), 6*MPD_TEXT_HEIGHT)
        };
    };
    MPD_WCA_ITEM(MFD_IND_ENG_WCA_1, 0.05, 0.6, 0)
    MPD_WCA_ITEM(MFD_IND_ENG_WCA_2, 0.05, 0.6, 1)
    MPD_WCA_ITEM(MFD_IND_ENG_WCA_3, 0.05, 0.6, 2)
    MPD_WCA_ITEM(MFD_IND_ENG_WCA_4, 0.05, 0.6, 3)
    MPD_WCA_ITEM(MFD_IND_ENG_WCA_5, 0.05, 0.6, 4)
};

//Emergency format: the immediate action steps of the active warning, in white under an inverse title
#define ENG_EMER_X 0.065
#define ENG_EMER_Y 0.598
#define ENG_EMER_PITCH 0.0385

class EmergencyFormat {
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_ENG_MODE), 4));
    class Emer_Box {
        type = "line";
        width = 3;
        points[] = {
            MPD_POINTS_BOX("Null", 0.045, (ENG_EMER_Y - 0.006), 0.855, (8 * ENG_EMER_PITCH + 0.012))
        };
    };
    class Emer_Title_Bar {
        color[] = MPD_COLOUR_WHITE;
        class Bar {
            type = "polygon";
            points[] = {
                {
                    {{ENG_EMER_X - MPD_BOX_PAD_X, ENG_EMER_Y}, 1},
                    {"Eng_Emer_Title", {ENG_EMER_X + MPD_BOX_PAD_X, ENG_EMER_Y}, 1},
                    {"Eng_Emer_Title", {ENG_EMER_X + MPD_BOX_PAD_X, ENG_EMER_Y + ENG_EMER_PITCH}, 1},
                    {{ENG_EMER_X - MPD_BOX_PAD_X, ENG_EMER_Y + ENG_EMER_PITCH}, 1}
                }
            };
        };
    };
    class Emer_Title_Text {
        color[] = {0, 0, 0, 1};
        MPD_TEXT_R(Emer_Title, ENG_EMER_X, ENG_EMER_Y, MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_TITLE))
    };
    class Emer_Steps {
        color[] = MPD_COLOUR_WHITE;
        MPD_TEXT_R(Emer_1, ENG_EMER_X, (ENG_EMER_Y + 1 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_1))
        MPD_TEXT_R(Emer_2, ENG_EMER_X, (ENG_EMER_Y + 2 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_2))
        MPD_TEXT_R(Emer_3, ENG_EMER_X, (ENG_EMER_Y + 3 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_3))
        MPD_TEXT_R(Emer_4, ENG_EMER_X, (ENG_EMER_Y + 4 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_4))
        MPD_TEXT_R(Emer_5, ENG_EMER_X, (ENG_EMER_Y + 5 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_5))
        MPD_TEXT_R(Emer_6, ENG_EMER_X, (ENG_EMER_Y + 6 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_6))
        MPD_TEXT_R(Emer_7, ENG_EMER_X, (ENG_EMER_Y + 7 * ENG_EMER_PITCH), MPD_TEXT_USER(MFD_TEXT_IND_ENG_EMER_7))
    };
};

class Hydraulics_Box {
    type = "line";
    width = 3;
    points[] = {
         MPD_POINTS_BOX(Eng_Hyd_Box, ENG_HYDRAULICS_X - 0.015, ENG_HYDRAULICS_Y, (5*MPD_TEXT_WIDTH + 4*MPD_TEXT_WIDTH + 0.03), (4*MPD_TEXT_HEIGHT+0.01))
    };
};

MPD_TEXT_BONE_R(Hydraulics_Label,      "Eng_Hyd_Box", ENG_HYDRAULICS_X, ENG_HYDRAULICS_Y, MPD_TEXT_STATIC("HYD PSI"))
MPD_TEXT_BONE_R(Hydraulics_Pri_Label,  "Eng_Hyd_Box", (ENG_HYDRAULICS_X + MPD_TEXT_WIDTH/2), (ENG_HYDRAULICS_Y+MPD_TEXT_HEIGHT+0.01), MPD_TEXT_STATIC("PRI"))
MPD_TEXT_BONE_R(Hydraulics_Util_Label, "Eng_Hyd_Box", (ENG_HYDRAULICS_X + MPD_TEXT_WIDTH/2), (ENG_HYDRAULICS_Y+2*MPD_TEXT_HEIGHT+0.01), MPD_TEXT_STATIC("UTIL"))
MPD_TEXT_BONE_R(Hydraulics_Acc_Label,  "Eng_Hyd_Box", (ENG_HYDRAULICS_X + MPD_TEXT_WIDTH/2), (ENG_HYDRAULICS_Y+3*MPD_TEXT_HEIGHT+0.01), MPD_TEXT_STATIC("ACC"))
MPD_TEXT_BONE_R(Hydraulics_Pri,        "Eng_Hyd_Box", (ENG_HYDRAULICS_X+5*MPD_TEXT_WIDTH), (ENG_HYDRAULICS_Y+MPD_TEXT_HEIGHT+0.01),    MPD_TEXT_USER(MFD_TEXT_IND_ENG_PRI_HYD_PSI))//MPD_TEXT_STATIC("2970"))
MPD_TEXT_BONE_R(Hydraulics_Util,       "Eng_Hyd_Box", (ENG_HYDRAULICS_X+5*MPD_TEXT_WIDTH), (ENG_HYDRAULICS_Y+2*MPD_TEXT_HEIGHT+0.01), MPD_TEXT_USER(MFD_TEXT_IND_ENG_UTIL_HYD_PSI))//MPD_TEXT_STATIC("2970"))
MPD_TEXT_BONE_R(Hydraulics_Acc,        "Eng_Hyd_Box", (ENG_HYDRAULICS_X+5*MPD_TEXT_WIDTH), (ENG_HYDRAULICS_Y+3*MPD_TEXT_HEIGHT+0.01), MPD_TEXT_USER(MFD_TEXT_IND_ENG_ACC_HYD_PSI))//MPD_TEXT_STATIC("3000"))

class GroundFormatOnly {
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_ENG_MODE), 1));

    class GroundFormatBoxes {
        type = "line";
        width = 3;
        points[] = {
            MPD_POINTS_BOX("Null", ENG_OIL_PSI_X - 0.015, ENG_OIL_PSI_Y, (5*MPD_TEXT_WIDTH + 4*MPD_TEXT_WIDTH + 0.03), (4*MPD_TEXT_HEIGHT+0.01))
        };
    };

    MPD_TEXT_R(Oil_PSI_Label_1, ENG_OIL_PSI_X, ENG_OIL_PSI_Y, MPD_TEXT_STATIC("ENGINE"))
    MPD_TEXT_R(Oil_PSI_Label_2, ENG_OIL_PSI_X, ENG_OIL_PSI_Y + MPD_TEXT_HEIGHT, MPD_TEXT_STATIC(" OIL PSI"))

    MPD_TEXT_L(Oil_PSI_1, ENG_OIL_PSI_X+4*MPD_TEXT_WIDTH+0.005, ENG_OIL_PSI_Y+2*MPD_TEXT_HEIGHT+0.01, MPD_TEXT_USER(MFD_TEXT_IND_ENG_OIL_PSI_1))
    MPD_TEXT_L(Oil_PSI_1_Label, ENG_OIL_PSI_X+3*MPD_TEXT_WIDTH+0.005, ENG_OIL_PSI_Y+3*MPD_TEXT_HEIGHT+0.01, MPD_TEXT_STATIC("1"))
    MPD_TEXT_L(Oil_PSI_2, ENG_OIL_PSI_X+9*MPD_TEXT_WIDTH-0.005, ENG_OIL_PSI_Y+2*MPD_TEXT_HEIGHT+0.01, MPD_TEXT_USER(MFD_TEXT_IND_ENG_OIL_PSI_2))
    MPD_TEXT_L(Oil_PSI_2_Label, ENG_OIL_PSI_X+8*MPD_TEXT_WIDTH-0.005, ENG_OIL_PSI_Y+3*MPD_TEXT_HEIGHT+0.01, MPD_TEXT_STATIC("2"))
};
