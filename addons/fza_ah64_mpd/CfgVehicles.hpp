class CfgVehicles {
    class Helicopter;
    class Helicopter_Base_F : Helicopter {
        class MFD;
        class Turrets;
        class NewTurret;
    };
    class fza_ah64base : Helicopter_Base_F {
        class MFD {
            #define MFD_IND_PAGE MFD_IND_PAGE_LEFT
            #define MFD_OFFSET MFD_OFFSET_L
            #define MPD_MASK_PASS
            #define MPD_BAR_ALPHA 0
            #define MPD_MASK_ALPHA 1
            class MPD_L_Mask {
                topLeft = "PLT_MPD_L_TL";
                topRight = "PLT_MPD_L_TR";
                bottomLeft = "PLT_MPD_L_BL";
                #include "mpd.hpp"
            };
            #undef MPD_MASK_PASS
            #define MPD_BAR_ALPHA 0.5
            #define MPD_MASK_ALPHA 0
            class MPD_L {
                topLeft = "PLT_MPD_L_TL";
                topRight = "PLT_MPD_L_TR";
                bottomLeft = "PLT_MPD_L_BL";
                #include "mpd.hpp"
            };
            #define MFD_IND_PAGE MFD_IND_PAGE_RIGHT
            #define MFD_OFFSET MFD_OFFSET_R
            #define MPD_MASK_PASS
            #define MPD_BAR_ALPHA 0
            #define MPD_MASK_ALPHA 1
            class MPD_R_Mask {
                topLeft = "PLT_MPD_R_TL";
                topRight = "PLT_MPD_R_TR";
                bottomLeft = "PLT_MPD_R_BL";
                #include "mpd.hpp"
            };
            #undef MPD_MASK_PASS
            #define MPD_BAR_ALPHA 0.5
            #define MPD_MASK_ALPHA 0
            class MPD_R {
                topLeft = "PLT_MPD_R_TL";
                topRight = "PLT_MPD_R_TR";
                bottomLeft = "PLT_MPD_R_BL";
                #include "mpd.hpp"
            };
        };
        class Turrets : Turrets {
            class MainTurret : NewTurret {
                class MFD {
                    #define MFD_IND_PAGE MFD_IND_PAGE_LEFT
                    #define MFD_OFFSET MFD_OFFSET_L
                    #define MPD_MASK_PASS
                    #define MPD_BAR_ALPHA 0
                    #define MPD_MASK_ALPHA 1
                    class MPD_L_Mask {
                        topLeft = "CPG_MPD_L_TL";
                        topRight = "CPG_MPD_L_TR";
                        bottomLeft = "CPG_MPD_L_BL";
                        #include "mpd.hpp"
                    };
                    #undef MPD_MASK_PASS
                    #define MPD_BAR_ALPHA 0.5
                    #define MPD_MASK_ALPHA 0
                    class MPD_L {
                        topLeft = "CPG_MPD_L_TL";
                        topRight = "CPG_MPD_L_TR";
                        bottomLeft = "CPG_MPD_L_BL";
                        #include "mpd.hpp"
                    };
                    #define MFD_IND_PAGE MFD_IND_PAGE_RIGHT
                    #define MFD_OFFSET MFD_OFFSET_R
                    #define MPD_MASK_PASS
                    #define MPD_BAR_ALPHA 0
                    #define MPD_MASK_ALPHA 1
                    class MPD_R_Mask {
                        topLeft = "CPG_MPD_R_TL";
                        topRight = "CPG_MPD_R_TR";
                        bottomLeft = "CPG_MPD_R_BL";
                        #include "mpd.hpp"
                    };
                    #undef MPD_MASK_PASS
                    #define MPD_BAR_ALPHA 0.5
                    #define MPD_MASK_ALPHA 0
                    class MPD_R {
                        topLeft = "CPG_MPD_R_TL";
                        topRight = "CPG_MPD_R_TR";
                        bottomLeft = "CPG_MPD_R_BL";
                        #include "mpd.hpp"
                    };
                };
            };
        };
        class EventHandlers {
            class fza_mpd {
                init = "[_this # 0] call fza_mpd_fnc_init";
            };
        };
        class FzaMpdPages {
            class Off {
                index = MPD_PAGE_OFF;
            };
            class Menu {
                index = MPD_PAGE_MENU;
                handleControl = "fza_mpd_fnc_pageMENUHandleControl";
            };
            class ENG {
                index = MPD_PAGE_ENG;
                draw = "fza_mpd_fnc_pageENGDraw";
                handleControl = "fza_mpd_fnc_pageENGHandleControl";
            };
            class FLT {
                index = MPD_PAGE_FLT;
                draw = "fza_mpd_fnc_pageFLTDraw";
                handleControl = "fza_mpd_fnc_pageFLTHandleControl";
            };
            class WCA {
                index = MPD_PAGE_WCA;
                draw = "fza_mpd_fnc_pageWCADraw";
                handleControl = "fza_mpd_fnc_pageWCAHandleControl";
            };
            class Fuel {
                index = MPD_PAGE_FUEL;
                draw = "fza_mpd_fnc_pageFUELDraw";
                handleControl = "fza_mpd_fnc_pageFUELHandleControl";
                class InitState {
                    checkActive = 0;
                    xferMenuOpen = 0;
                };
            };
            class WPN {
                index = MPD_PAGE_WPN;
                draw = "fza_mpd_fnc_pageWpnDraw";
                handleControl = "fza_mpd_fnc_pageWPNHandleControl";
                class InitState {
                    selectedWeapon = 0;
                    variant = 0;
                    wasOverride = 0;
                    popOutMenu = 0;
                };
            };
            #include "\fza_ah64_mpd\headers\tsd.hpp"
            class TSD {
                index = MPD_PAGE_TSD;
                draw  = "fza_mpd_fnc_pageTSDDraw";
                handleControl = "fza_mpd_fnc_pageTSDHandleControl";
                // The map's points and lines are drawn by a browser (fza_mpd_fnc_tsdHtmlDraw)
                htmlUrl   = "\fza_ah64_mpd\ui\tsd\tsd.html";
                htmlClass = "RscFzaMPDTsd";
                // Loaded before it is first opened (fza_mpd_fnc_htmlPreload), as are the other main HTML pages
                htmlPreload = 1;
                // Keeps the MPD's text boxes over the map (fza_mpd_fnc_update)
                usesIcons = 1;
                class InitState {
                    subPageVarPage[] = {0,0};
                    showScale = 0;
                    routeScroll = 0;
                };
                class PersistState {
                    mode = "nav";
                    ctr = 0;
                    tsdScale = 25000;
                    znType = 0;
                    znOpt = 0;
                    znDraw = 0;
                    znCount = 1;
                    znKm = 2;
                    znPfSel = 0;
                    znNfSel = 0;
                };
            };
            class DMS {
                index = MPD_PAGE_DMS;
                draw  = "fza_mpd_fnc_pageDMSDraw";
                handleControl = "fza_mpd_fnc_pageDMSHandleControl";
                class InitState {
                    subPageVarPage[] = {1,0};
                };
            };
            // Minigame selection menu - DMS page's IBIT (t3) button.
            class MINIGAMES {
                index = MPD_PAGE_MINIGAMES;
                draw = "fza_mpd_fnc_pageMinigamesDraw";
                handleControl = "fza_mpd_fnc_pageMinigamesHandleControl";
            };
            class DTU {
                index = MPD_PAGE_DTU;
                draw  = "fza_mpd_fnc_pageDTUDraw";
                handleControl = "fza_mpd_fnc_pageDTUHandleControl";
                class InitState {
                    subPage = DTU_ROOT;
                    loadState = MFD_DTU_LOAD_COMPLETE;
                };
            };
            class FCR {
                index = MPD_PAGE_FCR;
                htmlUrl   = "\fza_ah64_fcr\ui\scope\scope.html";
                htmlClass = "RscFzaFCRScope";
                htmlPreload = 1;
                usesIcons = 0; // targets drawn in the HTML canvas, not via drawIcons
                draw  = "fza_mpd_fnc_pageFCRDraw";
                handleControl = "fza_mpd_fnc_pageFCRHandleControl";
                class InitState {
                    subPageVarPage[] = {5,0};
                };
            };
            class FCRRMAP {
                index = MPD_PAGE_FCRRMAP;
                htmlUrl   = "\fza_ah64_fcr\ui\rmap\rmap.html";
                htmlClass = "RscFzaFCRRmap";
                htmlPreload = 1;
                usesIcons = 0; // targets drawn in the HTML canvas, not via drawIcons
                draw          = "fza_mpd_fnc_fcrRMAPDraw";
                handleControl = "fza_mpd_fnc_pageFCRRMAPHandleControl";
            };
            class FCRTPM {
                index = MPD_PAGE_FCRTPM;
                htmlUrl   = "\fza_ah64_fcr\ui\tpm\tpm.html";
                htmlClass = "RscFzaFCRTpm";
                htmlPreload = 1;
                usesIcons = 0; // obstacles drawn in the HTML canvas, not via drawIcons
                draw          = "fza_mpd_fnc_fcrTPMDraw";
                handleControl = "fza_mpd_fnc_pageFCRTPMHandleControl";
            };
            // The video and its symbology are drawn in the page's display, the button labels natively
            class VID {
                index = MPD_PAGE_VID;
                htmlUrl   = "\fza_ah64_mpd\ui\video\video.html";
                htmlClass = "RscFzaMPDVideo";
                htmlPreload = 1;
                draw          = "fza_mpd_fnc_pageVIDDraw";
                handleControl = "fza_mpd_fnc_pageVIDHandleControl";
                class InitState {
                    opened = 0;
                };
            };
            class ASE {
                index = MPD_PAGE_ASE;
                draw  = "fza_mpd_fnc_pageASEDraw";
                handleControl = "fza_mpd_fnc_pageASEHandleControl";
                // The threat symbols and tracking lines are drawn by a browser (fza_mpd_fnc_pageASEHtmlDraw)
                htmlUrl   = "\fza_ah64_mpd\ui\ase\ase.html";
                htmlClass = "RscFzaMPDAse";
                htmlPreload = 1;
                // Keeps the MPD's text boxes over the video underlay (fza_mpd_fnc_update)
                usesIcons = 1;
            };
            class CHAN {
                index = MPD_PAGE_CHAN;
                draw = "fza_mpd_fnc_pageCHANDraw";
                handleControl = "fza_mpd_fnc_pageCHANHandleControl";
                class PersistState {
                    missileChannel = 1;
                };
            };
            class FREQ {
                index = MPD_PAGE_FREQ;
                draw = "fza_mpd_fnc_pageFREQDraw";
                handleControl = "fza_mpd_fnc_pageFREQHandleControl";
            };
            class CODE {
                index = MPD_PAGE_CODE;
                draw = "fza_mpd_fnc_pageCODEDraw";
                handleControl = "fza_mpd_fnc_pageCODEHandleControl";
                class PersistState {
                    set = "LRFD";
                };
            };
            class PERF {
                index = MPD_PAGE_PERF;
                draw  = "fza_mpd_fnc_pagePERFDraw";
                handleControl = "fza_mpd_fnc_pagePerfHandleControl";
            };
            class ACUTIL {
                index = MPD_PAGE_ACUTIL;
                draw  = "fza_mpd_fnc_pageACUtilDraw";
                handleControl = "fza_mpd_fnc_pageACUtilHandleControl";
            };
            class ABR {
                index = MPD_PAGE_ABR;
                draw  = "fza_mpd_fnc_pageABRDraw";
                handleControl = "fza_mpd_fnc_pageABRHandleControl";
                class PersistState {
                    pageNumber = 1;
                };
            };
            class VER {
                index = MPD_PAGE_VER;
                draw  = "fza_mpd_fnc_pageVERDraw";
                handleControl = "fza_mpd_fnc_pageVERHandleControl";
                class InitState {
                    pageNumber = 1;
                    pageNumberMax = 1;
                };
            };
            class COORD {
                index = MPD_PAGE_COORD;
                draw  = "fza_mpd_fnc_pageCOORDDraw";
                handleControl = "fza_mpd_fnc_pageCOORDHandleControl";
                usesIcons = 1;
                class InitState {
                    pageNumber = 1;
                    pageNumberMax = 9;
                    pageType = 5;
                    PointSelected = -1;
                    shotatdel = 0;
                };
            };
            class COM {
                index = MPD_PAGE_COM;
                draw  = "fza_mpd_fnc_pageCOMDraw";
                handleControl = "fza_mpd_fnc_pageCOMHandleControl";
                class InitState {
                    sub = COM_SUB_PRESETS;
                    preset = 0;
                    options = 0;
                    pageNumber = 0;
                    item = 0;
                    store = 0;
                    search = "";
                };
            };
            class NET {
                index = MPD_PAGE_NET;
                draw  = "fza_mpd_fnc_pageNETDraw";
                handleControl = "fza_mpd_fnc_pageNETHandleControl";
                class InitState {
                    sub = NET_SUB_MEMBERS;
                    preset = 1;
                    slot = -1;
                    suffix = 0;
                    pageNumber = 0;
                    options = 0;
                    store = 0;
                    search = "";
                };
            };
            class MSG {
                index = MPD_PAGE_MSG;
                draw  = "fza_mpd_fnc_pageMSGDraw";
                handleControl = "fza_mpd_fnc_pageMSGHandleControl";
                class InitState {
                    sub = MSG_SUB_REC;
                    chosen = "";
                    pageNumber = -1;
                };
            };
            // The game pages (ASTEROIDS..CHECKERS) are added by fza_ah64_minigames, DOOM by fza_compat_doom
        };
    };
};
