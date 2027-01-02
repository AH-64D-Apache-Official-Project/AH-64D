// The cells of the COM and NET pages: two lines of text from the user text slots beside a button, with a box around the
// selected one. Each has a mark (fza_comms_fnc_mpdCells): 1 dimmed, 2 white with an arrow, as a place to store to
#define COM_CELL_USER(num) "user" + str (MFD_OFFSET + MFD_IND_COM_DIM + num - 1)
#define COM_CELL_DIM(num) "(1-0.65*(" + COM_CELL_USER(num) + ">0.5)*(" + COM_CELL_USER(num) + "<1.5))*(1-user" + str (MFD_IND_DIM) + ")"
#define COM_CELL_MARK(num) C_MPD_USER(MFD_IND_COM_DIM + num - 1)
#define COM_CELL_LINE_1(posY) (posY - 0.5 * MPD_TEXT_HEIGHT)
#define COM_CELL_LINE_2(posY) (posY + 0.5 * MPD_TEXT_HEIGHT)

#define COM_BOX(name, left, posY, span) class name { \
    type = "line"; \
    width = 2; \
    points[] = { \
        {{left - MPD_BOX_PAD_X, posY - 0.5 * MPD_TEXT_HEIGHT - 0.003}, 1}, \
        {{left + span + MPD_BOX_PAD_X, posY - 0.5 * MPD_TEXT_HEIGHT - 0.003}, 1}, \
        {{left + span + MPD_BOX_PAD_X, posY + 1.5 * MPD_TEXT_HEIGHT + 0.003}, 1}, \
        {{left - MPD_BOX_PAD_X, posY + 1.5 * MPD_TEXT_HEIGHT + 0.003}, 1}, \
        {{left - MPD_BOX_PAD_X, posY - 0.5 * MPD_TEXT_HEIGHT - 0.003}, 1}}; \
};

// The same round a cell's text, its far side moved by the bone
#define COM_BOX_FIT(bone, left, topY, bottomY, ax) class Box { \
    type = "line"; \
    width = 2; \
    points[] = { \
        {{(left) - (ax) * MPD_BOX_PAD_X, (topY) - 0.003}, 1}, \
        {bone, {(left) + (ax) * MPD_BOX_PAD_X, (topY) - 0.003}, 1}, \
        {bone, {(left) + (ax) * MPD_BOX_PAD_X, (bottomY) + 0.003}, 1}, \
        {{(left) - (ax) * MPD_BOX_PAD_X, (bottomY) + 0.003}, 1}, \
        {{(left) - (ax) * MPD_BOX_PAD_X, (topY) - 0.003}, 1}}; \
};

// Around a page button's two lines and the arrow above them
#define COM_BOX_TWO_C(name, posX, firstY, secondY, numChars) class name { \
    type = "line"; \
    width = 2; \
    points[] = { \
        {{posX - numChars / 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, firstY - 0.005 - MPD_ARROW_HEIGHT - MPD_ARROW_PAD}, 1}, \
        {{posX + numChars / 2 * MPD_TEXT_WIDTH + MPD_BOX_PAD_X, firstY - 0.005 - MPD_ARROW_HEIGHT - MPD_ARROW_PAD}, 1}, \
        {{posX + numChars / 2 * MPD_TEXT_WIDTH + MPD_BOX_PAD_X, secondY + MPD_TEXT_HEIGHT}, 1}, \
        {{posX - numChars / 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, secondY + MPD_TEXT_HEIGHT}, 1}, \
        {{posX - numChars / 2 * MPD_TEXT_WIDTH - MPD_BOX_PAD_X, firstY - 0.005 - MPD_ARROW_HEIGHT - MPD_ARROW_PAD}, 1}}; \
};

// A hollow arrow with its point at tipX, to the right with ax 1, to the left with -1
#define COM_ARROW(tipX, midY, ax) \
    {{tipX, midY}, 1}, \
    {{(tipX) - 0.008 * (ax), (midY) - 0.010}, 1}, \
    {{(tipX) - 0.008 * (ax), (midY) - 0.005}, 1}, \
    {{(tipX) - 0.018 * (ax), (midY) - 0.005}, 1}, \
    {{(tipX) - 0.018 * (ax), (midY) + 0.005}, 1}, \
    {{(tipX) - 0.008 * (ax), (midY) + 0.005}, 1}, \
    {{(tipX) - 0.008 * (ax), (midY) + 0.010}, 1}, \
    {{tipX, midY}, 1}

#define COM_CELL_L(num, posY) class Cell##num { \
    class Plain { \
        condition = C_COND(C_NOT(C_EQ(COM_CELL_MARK(num), 2))); \
        color[] = {__EVAL("0.2*" + COM_CELL_DIM(num)), __EVAL("1*" + COM_CELL_DIM(num)), 0, 1}; \
        MPD_TEXT_R(Line1, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_R(Line2, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
    }; \
    class White { \
        condition = C_COND(C_EQ(COM_CELL_MARK(num), 2)); \
        color[] = MPD_COLOUR_WHITE; \
        MPD_TEXT_R(Line1, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_R(Line2, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
        class Arrow { \
            type = "line"; \
            width = 3; \
            points[] = {COM_ARROW(0.026, posY, 1)}; \
        }; \
    }; \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SELECTED), num)); \
        COM_BOX_FIT("Com_Box_L", MPD_POS_BUTTON_L_X, posY - 0.5 * MPD_TEXT_HEIGHT, posY + 1.5 * MPD_TEXT_HEIGHT, 1) \
    }; \
};
#define COM_CELL_R(num, posY) class Cell##num { \
    class Plain { \
        condition = C_COND(C_NOT(C_EQ(COM_CELL_MARK(num), 2))); \
        color[] = {__EVAL("0.2*" + COM_CELL_DIM(num)), __EVAL("1*" + COM_CELL_DIM(num)), 0, 1}; \
        MPD_TEXT_L(Line1, MPD_POS_BUTTON_R_X, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_L(Line2, MPD_POS_BUTTON_R_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
    }; \
    class White { \
        condition = C_COND(C_EQ(COM_CELL_MARK(num), 2)); \
        color[] = MPD_COLOUR_WHITE; \
        MPD_TEXT_L(Line1, MPD_POS_BUTTON_R_X, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_L(Line2, MPD_POS_BUTTON_R_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
        class Arrow { \
            type = "line"; \
            width = 3; \
            points[] = {COM_ARROW(0.974, posY, -1)}; \
        }; \
    }; \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SELECTED), num)); \
        COM_BOX_FIT("Com_Box_R", MPD_POS_BUTTON_R_X, posY - 0.5 * MPD_TEXT_HEIGHT, posY + 1.5 * MPD_TEXT_HEIGHT, -1) \
    }; \
};

// A preset: its unit ID and net, and the radios on it. The right side's text starts at the same place in every row
#define COM_PRESET_CHARS 12
#define COM_PRESET(num, left, posY) class Cell##num { \
    MPD_TEXT_R(Line1, left, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
    MPD_TEXT_R(Line2, left, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_SELECTED), num)); \
        COM_BOX(Box, left, posY, COM_PRESET_CHARS * MPD_TEXT_WIDTH) \
    }; \
};
// The same as a place to store to, with an arrow: mark 2 white, 3 green for one that can't take the net
#define COM_PRESET_PLACE(num, left, posY, tipX, ax) class Place##num { \
    class White { \
        condition = C_COND(C_EQ(COM_CELL_MARK(num), 2)); \
        color[] = MPD_COLOUR_WHITE; \
        MPD_TEXT_R(Line1, left, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_R(Line2, left, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
        class Arrow { \
            type = "line"; \
            width = 3; \
            points[] = {COM_ARROW(tipX, posY, ax)}; \
        }; \
    }; \
    class Green { \
        condition = C_COND(C_EQ(COM_CELL_MARK(num), 3)); \
        MPD_TEXT_R(Line1, left, COM_CELL_LINE_1(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 2)) \
        MPD_TEXT_R(Line2, left, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
        class Arrow { \
            type = "line"; \
            width = 3; \
            points[] = {COM_ARROW(tipX, posY, ax)}; \
        }; \
    }; \
};
#define COM_PRESET_PLACE_L(num, posY) COM_PRESET_PLACE(num, MPD_POS_BUTTON_L_X, posY, 0.026, 1)
#define COM_PRESET_PLACE_R(num, posY) COM_PRESET_PLACE(num, (MPD_POS_BUTTON_R_X - COM_PRESET_CHARS * MPD_TEXT_WIDTH), posY, 0.974, -1)
#define COM_PRESET_L(num, posY) COM_PRESET(num, MPD_POS_BUTTON_L_X, posY)
#define COM_PRESET_R(num, posY) COM_PRESET(num, (MPD_POS_BUTTON_R_X - COM_PRESET_CHARS * MPD_TEXT_WIDTH), posY)

// A label over the value in a cell's second line, which is entered on the KU or chosen from a list.
// Each is a class of its own, as the game can't join a name in one macro for another to use
#define COM_FIELD_L(name, num, posY, label) class name { \
    MPD_TEXT_R(Label, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(posY), MPD_TEXT_STATIC(label)) \
    MPD_TEXT_R(Value, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
};
#define COM_FIELD_R(name, num, posY, label) class name { \
    MPD_TEXT_L(Label, MPD_POS_BUTTON_R_X, COM_CELL_LINE_1(posY), MPD_TEXT_STATIC(label)) \
    MPD_TEXT_L(Value, MPD_POS_BUTTON_R_X, COM_CELL_LINE_2(posY), MPD_TEXT_USER(MFD_TEXT_IND_COM_CELL + 2 * num - 1)) \
};

// The same with nothing behind it yet
#define COM_BARRED_L(name, posY, label, value) class name { \
    MPD_BOX_BAR_R(Bar, MPD_POS_BUTTON_L_X, posY) \
    MPD_TEXT_R(Label, MPD_POS_BUTTON_L_X, COM_CELL_LINE_1(posY), MPD_TEXT_STATIC(label)) \
    MPD_TEXT_R(Value, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(posY), MPD_TEXT_STATIC(value)) \
};
#define COM_BARRED_R(name, posY, label, value) class name { \
    MPD_BOX_BAR_L(Bar, MPD_POS_BUTTON_R_X, posY) \
    MPD_TEXT_L(Label, MPD_POS_BUTTON_R_X, COM_CELL_LINE_1(posY), MPD_TEXT_STATIC(label)) \
    MPD_TEXT_L(Value, MPD_POS_BUTTON_R_X, COM_CELL_LINE_2(posY), MPD_TEXT_STATIC(value)) \
};

#define COM_BARRED_BOX_L(name, posY, label, value, chars) COM_BARRED_L(name, posY, label, value) \
    MPD_BOX_R(name, MPD_POS_BUTTON_L_X, COM_CELL_LINE_2(posY), chars)
#define COM_BARRED_BOX_R(name, posY, label, value, chars) COM_BARRED_R(name, posY, label, value) \
    MPD_BOX_L(name, MPD_POS_BUTTON_R_X, COM_CELL_LINE_2(posY), chars)

// One of a multi-state button's options, boxed when it is the one selected
#define COM_OPTION_R(num, posY, label, chars) class Option##num { \
    MPD_TEXT_L(Label, MPD_POS_BUTTON_R_X, posY, MPD_TEXT_STATIC(label)) \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_OPTION), num)); \
        MPD_BOX_L(Box, MPD_POS_BUTTON_R_X, posY, chars) \
    }; \
};
#define COM_OPTION_L(num, posY, label, chars) class Option##num { \
    MPD_TEXT_R(Label, MPD_POS_BUTTON_L_X, posY, MPD_TEXT_STATIC(label)) \
    class Selected { \
        condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_OPTION), num)); \
        MPD_BOX_R(Box, MPD_POS_BUTTON_L_X, posY, chars) \
    }; \
};

// A page button at the top or bottom with nothing behind it yet
#define COM_BARRED_PAGE_T(name, posX, label, chars) MPD_ARROW_C(name, posX, MPD_POS_BUTTON_T_Y, chars) \
    MPD_BOX_BAR_T(name, posX, MPD_POS_BUTTON_T_Y) \
    MPD_TEXT_C(name, posX, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC(label))
#define COM_BARRED_PAGE_B(name, posX, label, chars) MPD_ARROW_C(name, posX, MPD_POS_BUTTON_B_Y, chars) \
    MPD_BOX_BAR_B(name, posX, MPD_POS_BUTTON_B_Y) \
    MPD_TEXT_C(name, posX, MPD_POS_BUTTON_B_Y, MPD_TEXT_STATIC(label))
// The upper line of a top or bottom button's two
#define COM_B_LINE_1 (MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.01)

// The bracket under a row of top buttons, broken round its label at posX
#define COM_BRACKET_Y 0.084
#define COM_BRACKET_T(name, leftX, rightX, posX, label, chars) class name { \
    class Lines { \
        type = "line"; \
        width = 2; \
        points[] = { \
            {{leftX, 0.006}, 1}, \
            {{leftX, COM_BRACKET_Y}, 1}, \
            {{posX - chars / 2 * MPD_TEXT_WIDTH - 0.004, COM_BRACKET_Y}, 1}, {}, \
            {{posX + chars / 2 * MPD_TEXT_WIDTH + 0.004, COM_BRACKET_Y}, 1}, \
            {{rightX, COM_BRACKET_Y}, 1}, \
            {{rightX, 0.006}, 1} \
        }; \
    }; \
    MPD_TEXT_PLAIN_C(Label, posX, COM_BRACKET_Y - 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC(label)) \
};

#define COM_CIRCLE(cx, cy) \
    {{(cx) - 0.010, cy}, 1}, \
    {{(cx) - 0.007, (cy) - 0.007}, 1}, \
    {{cx, (cy) - 0.010}, 1}, \
    {{(cx) + 0.007, (cy) - 0.007}, 1}, \
    {{(cx) + 0.010, cy}, 1}, \
    {{(cx) + 0.007, (cy) + 0.007}, 1}, \
    {{cx, (cy) + 0.010}, 1}, \
    {{(cx) - 0.007, (cy) + 0.007}, 1}, \
    {{(cx) - 0.010, cy}, 1}

// A white label in the middle above the window
#define COM_ABOVE_Y 0.095
#define COM_ABOVE(name, label) class name { \
    color[] = MPD_COLOUR_WHITE; \
    MPD_TEXT_PLAIN_C(Label, 0.5, COM_ABOVE_Y, MPD_TEXT_STATIC(label)) \
};

// The windows in the middle, their lines closer together than the buttons'
#define COM_WINDOW_X 0.415
#define COM_WINDOW_Y 0.150
#define COM_WINDOW_CHARS 8.3
#define COM_WINDOW_PITCH 0.036
#define COM_WINDOW_LINE(num) (COM_WINDOW_Y + (num) * COM_WINDOW_PITCH)
#define COM_WINDOW_BOX(name, left, topY, chars, rows) class name { \
    type = "line"; \
    width = 3; \
    points[] = { \
        MPD_POINTS_BOX("Null", left, (topY + 0.005), (chars * MPD_TEXT_WIDTH), (rows * COM_WINDOW_PITCH)) \
    }; \
};
#define COM_WINDOW_FREQ(num, row) class Freq##num { \
    condition = C_COND(C_NOT(C_EQ(C_MPD_USER(MFD_IND_COM_PRIMARY), num))); \
    MPD_TEXT_PLAIN_R(Freq, COM_WINDOW_X + MPD_TEXT_WIDTH, COM_WINDOW_LINE(row), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + row)) \
}; \
class Primary##num { \
    condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_COM_PRIMARY), num)); \
    color[] = MPD_COLOUR_WHITE; \
    MPD_TEXT_PLAIN_R(Freq, COM_WINDOW_X + MPD_TEXT_WIDTH, COM_WINDOW_LINE(row), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + row)) \
    class Arrow { \
        type = "line"; \
        width = 3; \
        points[] = {COM_ARROW((COM_WINDOW_X + 0.017), (COM_WINDOW_LINE(row) + 0.5 * MPD_TEXT_HEIGHT), 1)}; \
    }; \
};

// A member to send to at a top or a right button, boxed when chosen (fza_comms_fnc_subscriberDraw)
#define SUBSCRIBER_C(num, posX) class Subscriber##num { \
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_SUBS + num - 1), 0.5)); \
    MPD_TEXT_C(CallSign, posX, MPD_POS_BUTTON_T_Y, MPD_TEXT_USER(MFD_TEXT_IND_SUBS + num - 1)) \
    class Chosen { \
        condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_SUBS + num - 1), 1.5)); \
        MPD_BOX_C(Box, posX, MPD_POS_BUTTON_T_Y, 3) \
    }; \
};
#define SUBSCRIBER_R(num, posY) class Subscriber##num { \
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_SUBS + num - 1), 0.5)); \
    MPD_TEXT_BACKING_R(CallSign, MPD_POS_BUTTON_R_X - 3 * MPD_TEXT_WIDTH, posY, 3) \
    MPD_TEXT_L(CallSign, MPD_POS_BUTTON_R_X, posY, MPD_TEXT_USER(MFD_TEXT_IND_SUBS + num - 1)) \
    class Chosen { \
        condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_SUBS + num - 1), 1.5)); \
        MPD_BOX_L(Box, MPD_POS_BUTTON_R_X, posY, 3) \
    }; \
};
