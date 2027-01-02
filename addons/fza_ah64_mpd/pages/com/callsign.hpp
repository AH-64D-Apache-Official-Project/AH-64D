// The crew's own call sign, in the middle under the preset's window
class CallSignBox {
    type = "line";
    width = 3;
    points[] = {
        MPD_POINTS_BOX("Null", (0.5 - 5 * MPD_TEXT_WIDTH), 0.455, (10 * MPD_TEXT_WIDTH), (2 * MPD_TEXT_HEIGHT))
    };
};
MPD_TEXT_C(CallSignLabel, 0.5, 0.455, MPD_TEXT_STATIC("CALL SIGN"))
MPD_TEXT_C(CallSignOwn, 0.5, 0.455 + MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_COM_OWN))
