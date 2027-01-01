#ifndef FZA_AH64_DMS_CONSTANTS_H
#define FZA_AH64_DMS_CONSTANTS_H

#define MPD_ICON_TYPE_A 0
#define MPD_ICON_TYPE_B 1
#define MPD_ICON_TYPE_C 2
#define MPD_ICON_TYPE_D 3
#define MPD_ICON_TYPE_E 4
#define MPD_ICON_TYPE_F 5
#define MPD_ICON_TYPE_G 6

#define MPD_ICON_TEXT_ID 0
#define MPD_ICON_TEXT_FREE 1

#define POINT_TYPE_WP 0
#define POINT_TYPE_HZ 1
#define POINT_TYPE_CM 2
#define POINT_TYPE_BFT 3
#define POINT_TYPE_TG 4
#define POINT_TYPE_SHOT 5
#define POINT_TYPE_FCR 6
#define POINT_TYPE_ASE 7
#define POINT_TYPE_SYSTEM 8
#define POINT_TYPE_ZONE 9
#define POINT_TYPE_LINE 10
#define POINT_TYPE_AREA 11
#define POINT_TYPE_RFI 12

#define ZONE_COUNT_PF 8
#define ZONE_COUNT_NF 8
#define LINE_COUNT 15
#define AREA_COUNT 12
#define LINE_POINTS_MAX 4
#define ZONE_MIN_AREA 100

#define ZONE_KIND_PF 0
#define ZONE_KIND_NF 1

#define ZONE_CLASS_NONE 0
#define ZONE_CLASS_PF 1
#define ZONE_CLASS_NF 2

#define ZONE_STATE_ACTIVE_PF 0
#define ZONE_STATE_NF_ACTIVE 1
#define ZONE_STATE_NF_SINGLE 2
#define ZONE_STATE_OWN_PF 3
#define ZONE_STATE_DEFAULT [-1, [false,false,false,false,false,false,false,false], false, -1]

#define DTC_VERSION 1

#define ROUTE_COUNT 10
#define ROUTE_NAME_DEFAULTS ["ALPHA", "BRAVO", "DELTA", "ECHO", "HOTEL", "INDIA", "KILO", "LIMA", "MIKE", "OSCAR"]

#define POINT_COUNT_WP_HZ 50
#define POINT_COUNT_CM 49
#define POINT_COUNT_TG_TH 50
// An FCR target chosen by CAQ is stored at T50
#define POINT_INDEX_TG_FCR_CAQ 50
#define POINT_COUNT_SHOT 128
// The first ones are the aircraft's own, the rest those it was told of
#define POINT_COUNT_SHOT_OWN 16

#define POINT_GET_ARMA_POS 1
#define POINT_GET_FREE_TEXT 2
#define POINT_GET_TYPE 3
#define POINT_GET_ID 4
#define POINT_GET_IDENT 5
#define POINT_GET_GRID_COORD 6
#define POINT_GET_LAT_LONG 7
#define POINT_GET_ALT_MSL 8
#define POINT_GET_ALT_AGL 9
#define POINT_GET_FULL [0,10]

#define POINT_SET_FREE_TEXT 0
#define POINT_SET_ARMA_POS 1
#define POINT_SET_ALT_MSL 2
#define POINT_SET_IDENT 3

#define MPD_ICON_COLOR_GREEN {0.0, 1.0, 0.5, 1}
#define MPD_ICON_COLOR_BLUE {0.4, 0.6, 1.0, 1}
#define MPD_ICON_COLOR_RED {1.0, 0.0, 0.2, 1}
#define MPD_ICON_COLOR_YELLOW {1.0, 1.0, 0.0, 1}
#define MPD_ICON_COLOR_YELLOW_DIM {0.55, 0.55, 0.0, 1}
#define MPD_ICON_COLOR_GREEN_DIM {0.0, 0.55, 0.28, 1}

#define MPD_POSMODE_WORLD true
#define MPD_POSMODE_SCREEN false

#endif // FZA_AH64_DMS_CONSTANTS_H
