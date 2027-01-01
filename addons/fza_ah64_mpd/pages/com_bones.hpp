// The far side of the box round the selected cell of the COM and NET pages (MFD_IND_COM_BOX), from the button's side: to the
// right on the left of the page, to the left on the right. A linear bone is at maxPos at its min value.
class Com_Box_L {
    type = "linear";
    source = "user";
    sourceIndex = MFD_USER_NUM(MFD_IND_COM_BOX);
    min = 0;
    max = 20;
    minPos[] = {__EVAL(20 * MPD_TEXT_WIDTH), 0};
    maxPos[] = {0, 0};
};
class Com_Box_R {
    type = "linear";
    source = "user";
    sourceIndex = MFD_USER_NUM(MFD_IND_COM_BOX);
    min = 0;
    max = 20;
    minPos[] = {__EVAL(-20 * MPD_TEXT_WIDTH), 0};
    maxPos[] = {0, 0};
};
