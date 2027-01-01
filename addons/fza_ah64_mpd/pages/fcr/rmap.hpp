// Native MFD overlay for the FCRRMAP page, drawn above the HTML browser texture
// Painter order: scan bar → blackout mask → geometry/text (so mask clips scan bar at B-scope edges,
// and all HPP geometry/text appears on top of the mask).
#include "\fza_ah64_mpd\headers\mfdConstants.h"
#include "\fza_ah64_mpd\headers\mpd_defines.hpp"
#include "\fza_ah64_controls\headers\systemConstants.h"

class root {

    // 1. CUED LOS — before mask so it clips to the B-scope area
    class polys_CuedLOS {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        class Polygon {
            type = "polygon";
            points[] = {
                {
                    {"FCR_CuedLOS_X", 1, "FCR_CuedLOS_Y", {-0.005, 0.000}, 1},
                    {"FCR_CuedLOS_X", 1, "FCR_CuedLOS_Y", {0.000, -0.005}, 1},
                    {"FCR_CuedLOS_X", 1, "FCR_CuedLOS_Y", {0.005, 0.000}, 1},
                    {"FCR_CuedLOS_X", 1, "FCR_CuedLOS_Y", {0.000, 0.005}, 1}
                },
            };
        };
    };

    // 2. SCAN BAR — bone-driven, before mask; near L->R spans 0-4km, far R->L spans 4-8km
    class lines_show {
        condition = C_COND(C_AND(C_EQ(C_MPD_USER(MFD_IND_FCR_LINE_SHOW), 1), C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5)));
        class lines_continuous {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_TYPE), FCR_MODE_ON_CONTINUOUS));
            class nearBar {
                condition = C_COND(C_AND(C_LESS(0,C_MPD_USER(MFD_IND_FCR_ANIM)), C_LESS(C_MPD_USER(MFD_IND_FCR_ANIM),1.6)));
                class line {
                    type = "line";
                    width = 3;
                    points[] = {
                        {"FCR_RMAP_NearBar", {0, 0.513}, 1},
                        {"FCR_RMAP_NearBar", {0, 0.875}, 1}
                    };
                };
            };
            class farBar {
                condition = C_COND(C_AND(C_LESS(1.6,C_MPD_USER(MFD_IND_FCR_ANIM)), C_LESS(C_MPD_USER(MFD_IND_FCR_ANIM),3.2)));
                class line {
                    type = "line";
                    width = 3;
                    points[] = {
                        {"FCR_RMAP_FarBar", {0, 0.150}, 1},
                        {"FCR_RMAP_FarBar", {0, 0.513}, 1}
                    };
                };
            };
        };
        class lines_single {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_TYPE), FCR_MODE_ON_SINGLE));
            color[] = {__EVAL("(1-0.8*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("1*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("(1-1*user" + str (MFD_IND_MONO) + ")*(1-user" + str (MFD_IND_DIM) + ")"), 1};
            class nearBar {
                condition = C_COND(C_AND(C_LESS(0,C_MPD_USER(MFD_IND_FCR_ANIM)), C_LESS(C_MPD_USER(MFD_IND_FCR_ANIM),1.6)));
                class line {
                    type = "line";
                    width = 3;
                    points[] = {
                        {"FCR_RMAP_NearBar", {0, 0.513}, 1},
                        {"FCR_RMAP_NearBar", {0, 0.875}, 1}
                    };
                };
            };
            class farBar {
                condition = C_COND(C_AND(C_LESS(1.6,C_MPD_USER(MFD_IND_FCR_ANIM)), C_LESS(C_MPD_USER(MFD_IND_FCR_ANIM),3.2)));
                class line {
                    type = "line";
                    width = 3;
                    points[] = {
                        {"FCR_RMAP_FarBar", {0, 0.150}, 1},
                        {"FCR_RMAP_FarBar", {0, 0.513}, 1}
                    };
                };
            };
        };
    };

    // 3. BLACKOUT MASK — after the scan bar so it clips it, everything below draws on top.
    // Masks overlap ~0.005 into the B-scope box (border lines redraw over the seam) because the
    // HTML canvas can never line up pixel-perfect with the HPP footprint — same approach as TPM.
    // Not while zoomed: the zoomed square reaches past it
    class rmapBlackoutMask {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        color[] = {0, 0, 0, 1};
        class MaskLeft {
            type = "polygon";
            points[] = {
                {
                    {{0.000, 0.025}, 1},
                    {{0.185, 0.025}, 1},
                    {{0.185, 0.975}, 1},
                    {{0.000, 0.975}, 1}
                }
            };
        };
        class MaskRight {
            type = "polygon";
            points[] = {
                {
                    {{0.815, 0.025}, 1},
                    {{1.000, 0.025}, 1},
                    {{1.000, 0.975}, 1},
                    {{0.815, 0.975}, 1}
                }
            };
        };
        class MaskTop {
            type = "polygon";
            points[] = {
                {
                    {{0.000, 0.025}, 1},
                    {{1.000, 0.025}, 1},
                    {{1.000, 0.155}, 1},
                    {{0.000, 0.155}, 1}
                }
            };
        };
        class MaskBottom {
            type = "polygon";
            points[] = {
                {
                    {{0.000, 0.870}, 1},
                    {{1.000, 0.870}, 1},
                    {{1.000, 0.975}, 1},
                    {{0.000, 0.975}, 1}
                }
            };
        };
    };

    // ── 4. HAD BOX ───────────────────────────────────────────────────────────
    class lines_HAD {
        type = "line";
        width = 3;
        points[] = {
            //Top
            {{0.38, 0.894}, 1},
            {{0.62, 0.894}, 1},
            //Right
            {{0.62, 0.894}, 1},
            {{0.62, 0.984}, 1},
            //Bottom
            {{0.62, 0.984}, 1},
            {{0.38, 0.984}, 1},
            //Left
            {{0.38, 0.984}, 1},
            {{0.38, 0.894}, 1}, {},
            //Left HAD box
            MPD_POINTS_BOX("Null", 0.22-(6*MPD_TEXT_WIDTH), 0.939 - MPD_TEXT_HEIGHT, 12*MPD_TEXT_WIDTH, 2*MPD_TEXT_HEIGHT), {},
            //Right HAD box
            MPD_POINTS_BOX("Null", 0.78-(6*MPD_TEXT_WIDTH), 0.939 - MPD_TEXT_HEIGHT, 12*MPD_TEXT_WIDTH, 2*MPD_TEXT_HEIGHT), {},
        };
    };

    // 5. HEADING TAPE
    #include "..\common\fcrHeadingTape.hpp"
    class Obscurants {
        color[] = {0,0,0,1};
        class HeadingTape {
            type = "polygon";
            points[] = {
                {
                    {{0.5 - MPD_TEXT_WIDTH * 1.5, 0.06 - MPD_TEXT_HEIGHT}, 1},
                    {{0.5 + MPD_TEXT_WIDTH * 1.5, 0.06 - MPD_TEXT_HEIGHT}, 1},
                    {{0.5 + MPD_TEXT_WIDTH * 1.5, 0.06}, 1},
                    {{0.5 - MPD_TEXT_WIDTH * 1.5, 0.06}, 1}
                }
            };
        };
    };
    MPD_TEXT_C(Heading, 0.5, 0.015, source = "heading"; sourceScale = 1;)

    class headingTapeNotch {
        type = "line";
        width = 8;
        points[] = {
            {{0.5, 0.09}, 1},
            {{0.5, 0.13}, 1},
        };
    };

    // 6. B-SCOPE GEOMETRY — border matches HTML canvas RADAR_* bounds (0.18,0.150)-(0.82,0.875)
    // The B-scope geometry, not while zoomed; the zoomed area is drawn on the RMAP page (fcr_rmap_view.js)
    class bscopeOutline {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        class lines_bscopeOutline {
            type = "line";
            width = 2;
            points[] = {
                {{0.18, 0.150}, 1}, {{0.82, 0.150}, 1}, {{0.82, 0.875}, 1}, {{0.18, 0.875}, 1}, {{0.18, 0.150}, 1}, {},
            };
        };
    };

    // Partial-intensity range lines and tics which correspond to each scan size.
    // 2/4/6 km lines span the selected sector; 1/3/5/7 km tics ride the selected sector
    // boundary lines; azimuth tics on the top border mark the smaller scan-size half-angles.
    // 0.090625 HPP/km, x = 0.5 +- (halfAngle/45)*0.32.
    class bscopeRangeLinesTics {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        class wideSel {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 0));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.18, 0.694}, 1}, {{0.82, 0.694}, 1}, {},
                    {{0.18, 0.513}, 1}, {{0.82, 0.513}, 1}, {},
                    {{0.18, 0.331}, 1}, {{0.82, 0.331}, 1}, {},
                    {{0.18, 0.784}, 1}, {{0.21, 0.784}, 1}, {}, {{0.79, 0.784}, 1}, {{0.82, 0.784}, 1}, {},
                    {{0.18, 0.603}, 1}, {{0.21, 0.603}, 1}, {}, {{0.79, 0.603}, 1}, {{0.82, 0.603}, 1}, {},
                    {{0.18, 0.422}, 1}, {{0.21, 0.422}, 1}, {}, {{0.79, 0.422}, 1}, {{0.82, 0.422}, 1}, {},
                    {{0.18, 0.241}, 1}, {{0.21, 0.241}, 1}, {}, {{0.79, 0.241}, 1}, {{0.82, 0.241}, 1}, {},
                    {{0.3400, 0.150}, 1}, {{0.3400, 0.165}, 1}, {},
                    {{0.3933, 0.150}, 1}, {{0.3933, 0.165}, 1}, {},
                    {{0.4467, 0.150}, 1}, {{0.4467, 0.165}, 1}, {},
                    {{0.5000, 0.150}, 1}, {{0.5000, 0.165}, 1}, {},
                    {{0.5533, 0.150}, 1}, {{0.5533, 0.165}, 1}, {},
                    {{0.6067, 0.150}, 1}, {{0.6067, 0.165}, 1}, {},
                    {{0.6600, 0.150}, 1}, {{0.6600, 0.165}, 1}, {},
                };
            };
        };
        class medSel {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 1));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.34, 0.694}, 1}, {{0.66, 0.694}, 1}, {},
                    {{0.34, 0.513}, 1}, {{0.66, 0.513}, 1}, {},
                    {{0.34, 0.331}, 1}, {{0.66, 0.331}, 1}, {},
                    {{0.34, 0.784}, 1}, {{0.37, 0.784}, 1}, {}, {{0.63, 0.784}, 1}, {{0.66, 0.784}, 1}, {},
                    {{0.34, 0.603}, 1}, {{0.37, 0.603}, 1}, {}, {{0.63, 0.603}, 1}, {{0.66, 0.603}, 1}, {},
                    {{0.34, 0.422}, 1}, {{0.37, 0.422}, 1}, {}, {{0.63, 0.422}, 1}, {{0.66, 0.422}, 1}, {},
                    {{0.34, 0.241}, 1}, {{0.37, 0.241}, 1}, {}, {{0.63, 0.241}, 1}, {{0.66, 0.241}, 1}, {},
                    {{0.3933, 0.150}, 1}, {{0.3933, 0.165}, 1}, {},
                    {{0.4467, 0.150}, 1}, {{0.4467, 0.165}, 1}, {},
                    {{0.5000, 0.150}, 1}, {{0.5000, 0.165}, 1}, {},
                    {{0.5533, 0.150}, 1}, {{0.5533, 0.165}, 1}, {},
                    {{0.6067, 0.150}, 1}, {{0.6067, 0.165}, 1}, {},
                };
            };
        };
        class nrwSel {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 2));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.3933, 0.694}, 1}, {{0.6067, 0.694}, 1}, {},
                    {{0.3933, 0.513}, 1}, {{0.6067, 0.513}, 1}, {},
                    {{0.3933, 0.331}, 1}, {{0.6067, 0.331}, 1}, {},
                    {{0.3933, 0.784}, 1}, {{0.4233, 0.784}, 1}, {}, {{0.5767, 0.784}, 1}, {{0.6067, 0.784}, 1}, {},
                    {{0.3933, 0.603}, 1}, {{0.4233, 0.603}, 1}, {}, {{0.5767, 0.603}, 1}, {{0.6067, 0.603}, 1}, {},
                    {{0.3933, 0.422}, 1}, {{0.4233, 0.422}, 1}, {}, {{0.5767, 0.422}, 1}, {{0.6067, 0.422}, 1}, {},
                    {{0.3933, 0.241}, 1}, {{0.4233, 0.241}, 1}, {}, {{0.5767, 0.241}, 1}, {{0.6067, 0.241}, 1}, {},
                    {{0.4467, 0.150}, 1}, {{0.4467, 0.165}, 1}, {},
                    {{0.5000, 0.150}, 1}, {{0.5000, 0.165}, 1}, {},
                    {{0.5533, 0.150}, 1}, {{0.5533, 0.165}, 1}, {},
                };
            };
        };
        class zoomSel {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 3));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.4467, 0.694}, 1}, {{0.5533, 0.694}, 1}, {},
                    {{0.4467, 0.513}, 1}, {{0.5533, 0.513}, 1}, {},
                    {{0.4467, 0.331}, 1}, {{0.5533, 0.331}, 1}, {},
                    {{0.4467, 0.784}, 1}, {{0.4667, 0.784}, 1}, {}, {{0.5333, 0.784}, 1}, {{0.5533, 0.784}, 1}, {},
                    {{0.4467, 0.603}, 1}, {{0.4667, 0.603}, 1}, {}, {{0.5333, 0.603}, 1}, {{0.5533, 0.603}, 1}, {},
                    {{0.4467, 0.422}, 1}, {{0.4667, 0.422}, 1}, {}, {{0.5333, 0.422}, 1}, {{0.5533, 0.422}, 1}, {},
                    {{0.4467, 0.241}, 1}, {{0.4667, 0.241}, 1}, {}, {{0.5333, 0.241}, 1}, {{0.5533, 0.241}, 1}, {},
                    {{0.5000, 0.150}, 1}, {{0.5000, 0.165}, 1}, {},
                };
            };
        };
    };

    // ── 7. TEXT / BUTTONS / STATUS ───────────────────────────────────────────
    //R6, ACQ: drawn after the page, in mpd.hpp

    class text {
        //HAD left
        MPD_TEXT_R(SSS, 0.22 - (6*MPD_TEXT_WIDTH), 0.939 - MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_FCR_SSS))
        MPD_TEXT_L(RRS, 0.22 + (6*MPD_TEXT_WIDTH), 0.939 - MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_FCR_RRS))
        MPD_TEXT_R(SS,  0.22 - (6*MPD_TEXT_WIDTH), 0.939,                   MPD_TEXT_USER(MFD_TEXT_IND_FCR_SS))
        //HAD right
        MPD_TEXT_R(WC,  0.78 - (6*MPD_TEXT_WIDTH), 0.939 - MPD_TEXT_HEIGHT, MPD_TEXT_USER(MFD_TEXT_IND_FCR_WC))
        MPD_TEXT_R(WS,  0.78 - (6*MPD_TEXT_WIDTH), 0.939,                   MPD_TEXT_USER(MFD_TEXT_IND_FCR_WS))
    };

    class Cscope {
        MPD_TEXT_C(C_SCP, MPD_POS_BUTTON_TB_1_X - MPD_TEXT_WIDTH, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("C SCP"))
        class Boxed {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_CSCOPE), 1));
            MPD_BOX_C(UTIL, MPD_POS_BUTTON_TB_1_X - MPD_TEXT_WIDTH, MPD_POS_BUTTON_T_Y, 5)
        };
    };

    class elev {
        class polys_elev {
            type = "polygon";
            points[] = {
                {
                    { {0.060, 0.860}, 1 },
                    { {0.072, 0.850}, 1 },
                    { {0.072, 0.870}, 1 },
                },
            };
        };
        class lines_elev {
            type = "line";
            width = 3;
            points[] = {
                {{0.030, 0.800}, 1}, {{0.060, 0.800}, 1}, {},
                {{0.030, 0.815}, 1}, {{0.050, 0.815}, 1}, {},
                {{0.030, 0.830}, 1}, {{0.050, 0.830}, 1}, {},
                {{0.030, 0.845}, 1}, {{0.050, 0.845}, 1}, {},
                {{0.030, 0.860}, 1}, {{0.050, 0.860}, 1}, {},
                {{0.030, 0.875}, 1}, {{0.060, 0.875}, 1}, {},
                {{0.030, 0.890}, 1}, {{0.050, 0.890}, 1}, {},
                {{0.030, 0.905}, 1}, {{0.050, 0.905}, 1}, {},
                {{0.030, 0.920}, 1}, {{0.060, 0.920}, 1}, {},
                MPD_POINTS_BOX("Null", 0.95-(4*MPD_TEXT_WIDTH), 0.04, 4*MPD_TEXT_WIDTH, 0.9*MPD_TEXT_HEIGHT), {},
            };
        };
        MPD_TEXT_L(COUNT, 0.95, 0.04, MPD_TEXT_USER(MFD_TEXT_IND_FCR_COUNT))
    };

    class rmapVabs {
        //T6, until RF HO's sixth member needs it
        class UtilGate {
            condition = C_COND(C_OR(C_LESS(C_MPD_USER(MFD_IND_FCR_RFHO), 0.5), C_LESS(C_MPD_USER(MFD_IND_SUBS + 5), 0.5)));
            MPD_BOX_BAR_T(UTIL,    MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y)
            MPD_TEXT_C(UTIL,       MPD_POS_BUTTON_TB_6_X, MPD_POS_BUTTON_T_Y, MPD_TEXT_STATIC("UTIL"))
        };
        //R1 ZOOM, not while TGT is selected
        class ZoomGate {
            condition = C_COND(C_AND(C_NOT(C_MPD_USER(MFD_IND_FCR_TGT_MODE)), C_LESS(C_MPD_USER(MFD_IND_FCR_RFHO), 0.5)));
            MPD_TEXT_L(ZOOM_1,  MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_1_Y - 1.125 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("Z"))
            MPD_TEXT_L(ZOOM_2,  MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_1_Y - 0.375 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("O"))
            MPD_TEXT_L(ZOOM_3,  MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_1_Y + 0.375 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("O"))
            MPD_TEXT_L(ZOOM_4,  MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_1_Y + 1.125 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("M"))
            class ZoomBox {
                condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_FCR_ZOOM), 0.5));
                MPD_BOX_V(ZOOM, MPD_POS_BUTTON_R_X - MPD_TEXT_WIDTH, MPD_POS_BUTTON_LR_1_Y - 0.375 * MPD_TEXT_HEIGHT, 4)
            };
        };
        // NTS, TGT and RF HO only with FCR as this crew station's sight
        class fcrSightVabs {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SIGHT_FCR), 1));
            //R4, not while TGT is selected
            class RFHO_Gate {
                condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_FCR_TGT_MODE)));
                MPD_TEXT_L(RFHO_1, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_4_Y - 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("RF"))
                MPD_TEXT_L(RFHO_2, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_4_Y + 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("HO"))
            };
            //L1 NTS
            MPD_TEXT_R(NTS_1, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y - 0.75*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("N"))
            MPD_TEXT_R(NTS_2, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y,                        MPD_TEXT_STATIC("T"))
            MPD_TEXT_R(NTS_3, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_1_Y + 0.75*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("S"))
            //L4 TGT, once a scan has given targets to store
            class TGT_Avail {
                condition = C_COND(C_MPD_USER(MFD_IND_FCR_TGT_AVAIL));
                MPD_TEXT_R(TGT_1, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y - 0.75*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("T"))
                MPD_TEXT_R(TGT_2, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y,                        MPD_TEXT_STATIC("G"))
                MPD_TEXT_R(TGT_3, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_4_Y + 0.75*MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("T"))
            };
            // TGT boxed while selected, with ALL at L5; the store status window is drawn from mpd.hpp
            class TGT_Box {
                condition = C_COND(C_MPD_USER(MFD_IND_FCR_TGT_MODE));
                class Lines {
                    type = "line";
                    width = 2;
                    points[] = {
                        {{MPD_POS_BUTTON_L_X - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.75 * MPD_TEXT_HEIGHT}, 1},
                        {{MPD_POS_BUTTON_L_X + MPD_TEXT_WIDTH + MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.75 * MPD_TEXT_HEIGHT}, 1},
                        {{MPD_POS_BUTTON_L_X + MPD_TEXT_WIDTH + MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y + 1.6 * MPD_TEXT_HEIGHT}, 1},
                        {{MPD_POS_BUTTON_L_X - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y + 1.6 * MPD_TEXT_HEIGHT}, 1},
                        {{MPD_POS_BUTTON_L_X - MPD_BOX_PAD_X, MPD_POS_BUTTON_LR_4_Y - 0.75 * MPD_TEXT_HEIGHT}, 1}
                    };
                };
                MPD_TEXT_R(ALL, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y, MPD_TEXT_STATIC("ALL"))
            };
        };
        //L5 ELEV, ALL in its place while TGT is selected
        class ELEV_Gate {
            condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_FCR_TGT_MODE)));
            MPD_TEXT_R(ELEV_Label, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y - 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("ELEV"))
            MPD_BOX_R(ELEV, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y + 0.5 * MPD_TEXT_HEIGHT, 4)
            MPD_TEXT_R(ELEV, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y + 0.5 * MPD_TEXT_HEIGHT, MPD_TEXT_STATIC("AUTO"))
            MPD_BOX_BAR_R(ELEV, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_5_Y)
        };
    };

    // Fixed +-45 axis — sector boundary verticals per size,
    // selected full intensity, larger sizes dim (MFD ignores color alpha, so dim RGB)
    class sectorBoundaries {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        class medFull {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 1));
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.3400, 0.150}, 1}, {{0.3400, 0.875}, 1}, {},
                    {{0.6600, 0.150}, 1}, {{0.6600, 0.875}, 1}, {},
                };
            };
        };
        class medPartial {
            condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 1));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.3400, 0.150}, 1}, {{0.3400, 0.875}, 1}, {},
                    {{0.6600, 0.150}, 1}, {{0.6600, 0.875}, 1}, {},
                };
            };
        };
        class nrwFull {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 2));
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.3933, 0.150}, 1}, {{0.3933, 0.875}, 1}, {},
                    {{0.6067, 0.150}, 1}, {{0.6067, 0.875}, 1}, {},
                };
            };
        };
        class nrwPartial {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 3));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.3933, 0.150}, 1}, {{0.3933, 0.875}, 1}, {},
                    {{0.6067, 0.150}, 1}, {{0.6067, 0.875}, 1}, {},
                };
            };
        };
        class zoomFull {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 3));
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.4467, 0.150}, 1}, {{0.4467, 0.875}, 1}, {},
                    {{0.5533, 0.150}, 1}, {{0.5533, 0.875}, 1}, {},
                };
            };
        };
    };

    // Single RFI tic on each outer boundary of the wide sector symbol (6.75 km)
    class rfiTics {
        condition = C_COND(C_LESS(C_MPD_USER(MFD_IND_FCR_ZOOM), 1.5));
        class wideFull {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 0));
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.180, 0.2633}, 1}, {{0.150, 0.2633}, 1}, {},
                    {{0.820, 0.2633}, 1}, {{0.850, 0.2633}, 1}, {},
                };
            };
        };
        class widePartial {
            condition = C_COND(C_MORE(C_MPD_USER(MFD_IND_FCR_SCAN_SIZE), 0));
            color[] = {__EVAL("0.05*(1-user" + str (MFD_IND_DIM) + ")"), __EVAL("0.25*(1-user" + str (MFD_IND_DIM) + ")"), 0, 1};
            class lines {
                type = "line";
                width = 2;
                points[] = {
                    {{0.180, 0.2633}, 1}, {{0.150, 0.2633}, 1}, {},
                    {{0.820, 0.2633}, 1}, {{0.850, 0.2633}, 1}, {},
                };
            };
        };
    };

    // Not while TGT is selected
    class fcrOffsetArrows {
        condition = C_COND(C_NOT(C_MPD_USER(MFD_IND_FCR_TGT_MODE)));
        class leftArrowHollow {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_L), 1));
            class lines {
                type = "line";
                width = 3;
                points[] = {
                    {{0.025, 0.335}, 1},
                    {{0.054, 0.320}, 1},
                    {{0.060, 0.320}, 1},
                    {{0.060, 0.328}, 1},
                    {{0.078, 0.328}, 1},
                    {{0.078, 0.344}, 1},
                    {{0.060, 0.344}, 1},
                    {{0.060, 0.352}, 1},
                    {{0.054, 0.352}, 1},
                    {{0.025, 0.335}, 1},
                };
            };
        };
        class leftArrowSolid {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_L), 2));
            class poly {
                type = "polygon";
                points[] = {
                    {{{0.025, 0.335}, 1}, {{0.054, 0.320}, 1}, {{0.054, 0.352}, 1}},
                    {{{0.054, 0.352}, 1}, {{0.054, 0.320}, 1}, {{0.060, 0.320}, 1}, {{0.060, 0.352}, 1}},
                    {{{0.060, 0.328}, 1}, {{0.078, 0.328}, 1}, {{0.078, 0.344}, 1}, {{0.060, 0.344}, 1}}
                };
            };
        };
        class leftArrowBrick {
            condition = C_COND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_L), 3));
            MPD_BOX_BAR_R(leftArrowBrick, MPD_POS_BUTTON_L_X, MPD_POS_BUTTON_LR_2_Y)
        };
        class rightArrowHollow {
            condition = C_COND(C_AND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_R), 1), C_LESS(C_MPD_USER(MFD_IND_FCR_RFHO), 0.5)));
            class lines {
                type = "line";
                width = 3;
                points[] = {
                    {{0.975, 0.335}, 1},
                    {{0.946, 0.320}, 1},
                    {{0.940, 0.320}, 1},
                    {{0.940, 0.328}, 1},
                    {{0.922, 0.328}, 1},
                    {{0.922, 0.344}, 1},
                    {{0.940, 0.344}, 1},
                    {{0.940, 0.352}, 1},
                    {{0.946, 0.352}, 1},
                    {{0.975, 0.335}, 1},
                };
            };
        };
        class rightArrowSolid {
            condition = C_COND(C_AND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_R), 2), C_LESS(C_MPD_USER(MFD_IND_FCR_RFHO), 0.5)));
            class poly {
                type = "polygon";
                points[] = {
                    {{{0.975, 0.335}, 1}, {{0.946, 0.320}, 1}, {{0.946, 0.352}, 1}},
                    {{{0.946, 0.352}, 1}, {{0.946, 0.320}, 1}, {{0.940, 0.320}, 1}, {{0.940, 0.352}, 1}},
                    {{{0.940, 0.328}, 1}, {{0.922, 0.328}, 1}, {{0.922, 0.344}, 1}, {{0.940, 0.344}, 1}}
                };
            };
        };
        class rightArrowBrick {
            condition = C_COND(C_AND(C_EQ(C_MPD_USER(MFD_IND_FCR_ARROW_R), 3), C_LESS(C_MPD_USER(MFD_IND_FCR_RFHO), 0.5)));
            MPD_BOX_BAR_L(rightArrowBrick, MPD_POS_BUTTON_R_X, MPD_POS_BUTTON_LR_2_Y)
        };
    };

};
