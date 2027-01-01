// The selected preset: unit ID, call sign, its frequencies with the primary one marked, and its net if it has one
class Window {
    condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_COM_PRIMARY), 0.5));
    class WithoutNet {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_COM_WINDOW_NET)));
        COM_WINDOW_BOX(Outline, COM_WINDOW_X, COM_WINDOW_Y, COM_WINDOW_CHARS, 6)
    };
    class WithNet {
        condition = C_COND(C_MPD_USER(MFD_IND_COM_WINDOW_NET));
        COM_WINDOW_BOX(Outline, COM_WINDOW_X, COM_WINDOW_Y, COM_WINDOW_CHARS, 7)
        MPD_TEXT_PLAIN_R(Net, COM_WINDOW_X + MPD_TEXT_WIDTH, COM_WINDOW_LINE(6), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 6))
    };
    MPD_TEXT_PLAIN_R(Unit, COM_WINDOW_X, COM_WINDOW_LINE(0), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW))
    MPD_TEXT_PLAIN_R(CallSign, COM_WINDOW_X + MPD_TEXT_WIDTH, COM_WINDOW_LINE(1), MPD_TEXT_USER(MFD_TEXT_IND_COM_WINDOW + 1))
    COM_WINDOW_FREQ(1, 2)
    COM_WINDOW_FREQ(2, 3)
    COM_WINDOW_FREQ(3, 4)
    COM_WINDOW_FREQ(4, 5)
};
