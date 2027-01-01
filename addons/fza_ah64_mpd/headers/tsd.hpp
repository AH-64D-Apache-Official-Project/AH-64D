#ifndef FZA_AH64_MPD_HEADERS_TSD_HPP
#define FZA_AH64_MPD_HEADERS_TSD_HPP

//TSD Pages
#define TSD_ROOT                [0, 0]
#define TSD_SHOW                [1, 0]

//Waypoint sub-page selections
#define TSD_WPT                 [2, 0]
#define TSD_WPT_ADD             [2, 1]
//--Delete
#define TSD_WPT_DEL_NOPOINTSEL  [2, 2]
#define TSD_WPT_DEL_POINTSEL    [2, 3]
//--Edit
#define TSD_WPT_EDT_NOPOINTSEL  [2, 4]
#define TSD_WPT_EDT_POINTSEL    [2, 5]
#define TSD_WPT_STO             [2, 6]
#define TSD_WPT_XMIT            [2, 7]

//Route sub-page selections     
#define TSD_RTE                 [3, 0]
#define TSD_RTE_ADD_NOPOINTSEL  [3, 1]
#define TSD_RTE_ADD_POINTSEL    [3, 2]
#define TSD_RTE_DEL             [3, 3]
//--Direct
#define TSD_RTE_DIR_NOPOINTSEL  [3, 4]
#define TSD_RTE_DIR_POINTSEL    [3, 5]
#define TSD_RTE_RVW             [3, 6]
#define TSD_RTE_RTM             [3, 7]                   

//Threat sub-page selections    
#define TSD_THRT                [4, 0]
#define TSD_THRT_ADD            [4, 1]
//--Delete
#define TSD_THRT_DEL_NOPOINTSEL [4, 2]
#define TSD_THRT_DEL_POINTSEL   [4, 3]
//--Edit
#define TSD_THRT_EDT_NOPOINTSEL [4, 4]
#define TSD_THRT_EDT_POINTSEL   [4, 5]
#define TSD_THRT_STO            [4, 6]
#define TSD_THRT_XMIT           [4, 7]

// The PAN page
#define TSD_PAN                 [5, 0]

// The ZN page: the root, NF zone choice, delete, PF zone assignment
#define TSD_ZN                  [6, 0]
#define TSD_ZN_NF_SEL           [6, 1]
#define TSD_ZN_DEL              [6, 2]
#define TSD_ZN_ASN              [6, 3]

// The RPT page
#define TSD_RPT                 [7, 0]

// The map inside its border, [left, top, right, bottom] in MPD units: symbols and lines are clipped to it and the cursor works
// on it
#define TSD_MAP_CLIP            [0.095, 0.095, 0.905, 0.905]

// ZOOM: the map 20 percent larger about the ownship, and a place y down a TSD drawn as if centred (CTR), zoomed
#define TSD_ZOOM_FACTOR         1.2
#define TSD_ZOOMED(posY)        (0.5 + TSD_ZOOM_FACTOR * ((posY) - 0.5))

//FCR Page
#define FCR_GTM                 [5, 0]
#define FCR_ATM                 [5, 1]

//ASE Page
#define ASE_ROOT                [6, 0]

//DTU Pages
#define DTU_ROOT                0
#define DTU_LOAD_STATUS         1

#endif
