//B2 and B3, when there is more than one page
class Paged {
    condition = C_COND(C_MPD_USER(MFD_IND_COM_PAGED));
    MPD_TEXT_C(Page, ((MPD_POS_BUTTON_TB_2_X + MPD_POS_BUTTON_TB_3_X) / 2), MPD_POS_BUTTON_B_Y - MPD_TEXT_HEIGHT + 0.01, MPD_TEXT_STATIC("PAGE"))
    MPD_TEXT_C(PageOf, ((MPD_POS_BUTTON_TB_2_X + MPD_POS_BUTTON_TB_3_X) / 2), MPD_POS_BUTTON_B_Y, MPD_TEXT_USER(MFD_TEXT_IND_COM_PAGE))
    MPD_BOLD_PAGE_SCROLL
    class Arrows {
        type = "line";
        width = 3;
        points[] = {
            {{0.278, 0.966}, 1},
            {{0.302, 0.951}, 1},
            {{0.308, 0.951}, 1},
            {{0.308, 0.959}, 1},
            {{0.326, 0.959}, 1},
            {{0.326, 0.975}, 1},
            {{0.308, 0.975}, 1},
            {{0.308, 0.983}, 1},
            {{0.302, 0.983}, 1},
            {{0.278, 0.966}, 1},
            {},
            {{0.502, 0.966}, 1},
            {{0.478, 0.951}, 1},
            {{0.472, 0.951}, 1},
            {{0.472, 0.959}, 1},
            {{0.454, 0.959}, 1},
            {{0.454, 0.975}, 1},
            {{0.472, 0.975}, 1},
            {{0.472, 0.983}, 1},
            {{0.478, 0.983}, 1},
            {{0.502, 0.966}, 1}
        };
    };
};
