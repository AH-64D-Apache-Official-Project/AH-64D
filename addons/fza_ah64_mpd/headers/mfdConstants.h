#ifndef FZA_AH64_MPD_MFD_CONSTANTS_H
#define FZA_AH64_MPD_MFD_CONSTANTS_H

#define MFD_IND_BATT 0
#define MFD_IND_PAGE_LEFT 1
#define MFD_IND_PAGE_RIGHT 2
#define MFD_IND_KU_STATE 3
#define MFD_IND_IAFS_INSTALLED 4
//5,6,7,8,9
#define MFD_IND_ARM_SAFE 5
#define MFD_IND_GND_ORIDE 6
#define MFD_IND_EMER_HYD 7
#define MFD_IND_MSTR_CAUT 8
#define MFD_IND_MSTR_WARN 9
//10, 11: ACQ list open, 12, 13: mask pass (mpd_defines.hpp)
//14 to 17: ENG page timers
//18, 19: MPD cursor
// BRT and DAY/NIGHT/MONO (fza_mpd_fnc_update): how much the left/right MPD's colours are dimmed, 0 full to 1 black,
// and MONO on it, 0/1
#define MFD_IND_DIM_L 20
#define MFD_IND_DIM_R 21
#define MFD_IND_MONO_L 22
#define MFD_IND_MONO_R 23
#define MFD_IND_TW_UNLK 24
//25 to 28: UFD radio rows, 29: the radios selected for IDM, 5 x the player's crew station + the other one, each 0 none or
//the radio's row, 1 to 4 (fza_comms_fnc_ufdUpdate)
#define MFD_IND_UFD_RADIO 25
#define MFD_IND_UFD_IDM 29

#define MFD_TEXT_IND_UFDTEXT0 0
#define MFD_TEXT_IND_KU 9
#define MFD_TEXT_IND_UFD_FUEL 10


// Globals 0-29, then 40 per MPD: left 30-69, right 70-109 (mfdMaxUserValues 110)
#define MFD_OFFSET_L 30
#define MFD_OFFSET_R 70

//Flight page
#define MFD_TEXT_IND_FLT_TORQUE       0
#define MFD_TEXT_IND_FLT_AIRSPEED     1
#define MFD_TEXT_IND_FLT_DESTINATION  2
#define MFD_TEXT_IND_FLT_GROUNDSPEED  3
#define MFD_TEXT_IND_FLT_DISTANCETOGO 4
#define MFD_TEXT_IND_FLT_TIMETOGO     5
#define MFD_TEXT_IND_FLT_BALT         6
#define MFD_TEXT_IND_FLT_GALT         7
#define MFD_TEXT_IND_FLT_ACQ_SRC      10

#define MFD_IND_FLT_TURN 0
#define MFD_IND_FLT_SLIP 1
#define MFD_IND_FLT_COMMAND_HEADING 2
#define MFD_IND_FLT_FCR_CENTERLINE 3
#define MFD_IND_FLT_ALTERNATE_SENSOR 4
#define MFD_IND_FLT_FLY_TO_CUE_X 5
#define MFD_IND_FLT_FLY_TO_CUE_Y 6
#define MFD_IND_FLT_FLIGHT_PATH_X 7
#define MFD_IND_FLT_FLIGHT_PATH_Y 8
#define MFD_IND_FLT_ACQ_BOX 9
#define MFD_IND_FLT_VERT_SPEED 10

//Fuel page
#define MFD_IND_FUEL_IAFS_INSTALLED       0
#define MFD_IND_FUEL_IAFS_ON              1
// 1=FWD, 2=NORM, 3=AFT
#define MFD_IND_FUEL_CROSSFEED            2
#define MFD_IND_FUEL_BOOST_ON             3
// 1=OFF, 2=FWD, 3=AFT, 4=AUTO
#define MFD_IND_FUEL_XFER_MODE            4
#define MFD_IND_FUEL_FWD_LOW             5
#define MFD_IND_FUEL_AFT_LOW             6
#define MFD_IND_FUEL_CHECK_ACTIVE        7
#define MFD_IND_FUEL_L_AUX_ON            8
#define MFD_IND_FUEL_R_AUX_ON            9
#define MFD_IND_FUEL_XFER_MENU          10
#define MFD_IND_FUEL_XFEED_OPEN         11
#define MFD_IND_FUEL_INTERCELL_XFER_ACTIVE 12
#define MFD_IND_FUEL_ENDR_INT_LOW       13
// 0-3=FWD->AFT, 4-7=AFT->FWD
#define MFD_IND_FUEL_INTERCELL_XFER_PHASE 14
#define MFD_IND_FUEL_ENG1_LINE_NEW      15
#define MFD_IND_FUEL_INTERCELL_LINE_NEW 16
#define MFD_IND_FUEL_IAFS_LINE_NEW      17
#define MFD_IND_FUEL_AUX_LINE_NEW       18
#define MFD_IND_FUEL_ENG2_LINE_NEW      19
#define MFD_IND_FUEL_L_AUX_FLOWING      20
#define MFD_IND_FUEL_ENG1_FLOWING       21
#define MFD_IND_FUEL_ENG2_FLOWING       22
#define MFD_IND_FUEL_INTERCELL_FLOWING  23
#define MFD_IND_FUEL_IAFS_EMPTY         24
#define MFD_IND_FUEL_AUX_EMPTY          25
#define MFD_IND_FUEL_IAFS_FWD_FLOWING   26
#define MFD_IND_FUEL_IAFS_AFT_FLOWING   27
// -1=not present, >=0 mass lbs
#define MFD_IND_FUEL_STN1_MASS          28
#define MFD_IND_FUEL_STN2_MASS          29
#define MFD_IND_FUEL_STN3_MASS          30
#define MFD_IND_FUEL_STN4_MASS          31
#define MFD_IND_FUEL_R_AUX_FLOWING      32
#define MFD_IND_FUEL_ENG1_FIRE_ARMED    33
#define MFD_IND_FUEL_ENG2_FIRE_ARMED    34
#define MFD_IND_FUEL_CHECK_RUNNING       35
#define MFD_IND_FUEL_CHECK_DONE          36
#define MFD_IND_FUEL_CHECK_MINUTES       37

#define MFD_TEXT_IND_FUEL_FWD        0
#define MFD_TEXT_IND_FUEL_AFT        1
#define MFD_TEXT_IND_FUEL_INT        2
#define MFD_TEXT_IND_FUEL_ENDR_INT   3
#define MFD_TEXT_IND_FUEL_FLOW_1     4
#define MFD_TEXT_IND_FUEL_FLOW_2     5
#define MFD_TEXT_IND_FUEL_FLOW_TOT   6
#define MFD_TEXT_IND_FUEL_IAFS       7
#define MFD_TEXT_IND_FUEL_ENDR_TOT   8
#define MFD_TEXT_IND_FUEL_TOT        9
#define MFD_TEXT_IND_FUEL_SFR        10
#define MFD_TEXT_IND_FUEL_CHK_ELAPSED 11
#define MFD_TEXT_IND_FUEL_CHK_BURN    12
#define MFD_TEXT_IND_FUEL_CHK_BURNOUT 13
#define MFD_TEXT_IND_FUEL_CHK_VFR     14
#define MFD_TEXT_IND_FUEL_CHK_IFR     15
#define MFD_TEXT_IND_FUEL_CHK_START   16

//Engine page
#define MFD_IND_ENG_TORQUE_1 0
#define MFD_IND_ENG_TORQUE_2 1
#define MFD_IND_ENG_TGT_1 2
#define MFD_IND_ENG_TGT_2 3
#define MFD_IND_ENG_NP_1 4
#define MFD_IND_ENG_NP_2 5
#define MFD_IND_ENG_NR 6
#define MFD_IND_ENG_TORQUE_BAR 7
#define MFD_IND_ENG_TGT_BAR 8
//1 ground, 2 in flight, 3 warnings or cautions listed, 4 emergency procedure
#define MFD_IND_ENG_MODE 9
#define MFD_IND_ENG_START 10

#define MFD_IND_ENG_WCA_1 11
#define MFD_IND_ENG_WCA_2 12
#define MFD_IND_ENG_WCA_3 13
#define MFD_IND_ENG_WCA_4 14
#define MFD_IND_ENG_WCA_5 15

#define MFD_IND_ENG_ACQ_BOX 16

//0 normal, 1 in a timed range, 2 past the maximum
#define MFD_IND_ENG_TORQUE_RANGE_1 17
#define MFD_IND_ENG_TORQUE_RANGE_2 18
#define MFD_IND_ENG_TGT_RANGE_1 19
#define MFD_IND_ENG_TGT_RANGE_2 20
#define MFD_IND_ENG_NP_RANGE_1 21
#define MFD_IND_ENG_NP_RANGE_2 22
#define MFD_IND_ENG_NG_RANGE_1 23
#define MFD_IND_ENG_NG_RANGE_2 24

#define MFD_IND_ENG_EMER_TITLE_LEN 25

//Not offset, as 31 to 38 on the page are the ACQ list's; both MPDs show the same
//Which engines' timers are running: 0 neither, 1 engine 1, 2 engine 2, 3 both
#define MFD_IND_ENG_TORQUE_TIMER_AT 14
#define MFD_IND_ENG_TGT_TIMER_AT 15
#define MFD_IND_ENG_NG_TIMER_AT 16
#define MFD_IND_ENG_NP_TIMER_AT 17

#define MFD_TEXT_IND_ENG_TORQUE_1 0
#define MFD_TEXT_IND_ENG_TORQUE_2 1
#define MFD_TEXT_IND_ENG_TGT_1 2
#define MFD_TEXT_IND_ENG_TGT_2 3
#define MFD_TEXT_IND_ENG_NP_1 4
#define MFD_TEXT_IND_ENG_NP_2 5
#define MFD_TEXT_IND_ENG_NR 6
#define MFD_TEXT_IND_ENG_NG_1 7
#define MFD_TEXT_IND_ENG_NG_2 8
#define MFD_TEXT_IND_ENG_OIL_PSI_1 9
#define MFD_TEXT_IND_ENG_OIL_PSI_2 10

#define MFD_TEXT_IND_ENG_WCA_1 11
#define MFD_TEXT_IND_ENG_WCA_2 12
#define MFD_TEXT_IND_ENG_WCA_3 13
#define MFD_TEXT_IND_ENG_WCA_4 14
#define MFD_TEXT_IND_ENG_WCA_5 15

#define MFD_TEXT_IND_ENG_ACQ_SRC 16

#define MFD_TEXT_IND_ENG_PRI_HYD_PSI  17
#define MFD_TEXT_IND_ENG_UTIL_HYD_PSI 18
#define MFD_TEXT_IND_ENG_ACC_HYD_PSI  19

#define MFD_TEXT_IND_ENG_TORQUE_TIMER 20
#define MFD_TEXT_IND_ENG_TGT_TIMER 21
#define MFD_TEXT_IND_ENG_NG_TIMER 22
#define MFD_TEXT_IND_ENG_NP_TIMER_1 23
#define MFD_TEXT_IND_ENG_NP_TIMER_2 24

#define MFD_TEXT_IND_ENG_EMER_TITLE 25
#define MFD_TEXT_IND_ENG_EMER_1 26
#define MFD_TEXT_IND_ENG_EMER_2 27
#define MFD_TEXT_IND_ENG_EMER_3 28
#define MFD_TEXT_IND_ENG_EMER_4 29
#define MFD_TEXT_IND_ENG_EMER_5 30
#define MFD_TEXT_IND_ENG_EMER_6 31
#define MFD_TEXT_IND_ENG_EMER_7 32

//Weapon Page

// 0 when safe, 1 when armed.
#define MFD_IND_WPN_MASTER_ARM 0
#define MFD_IND_WPN_CHAFF_ARM 1

// 1-indexed position of the selected hellfire
#define MFD_IND_WPN_SELECTED_HF 2
// 1-indexed position of the selected rocket.
#define MFD_IND_WPN_SELECTED_RKT 3
// Current WASed/Selected weapon - 0 - None, 1 - Gun, 2 - Rkt, 3 - Msl, 4 - ATAS (joking)
#define MFD_IND_WPN_WAS 4
#define MFD_IND_WPN_SELECTED_WPN 5
// Whether that rocket pod is present. 0 - neither pod is present, 1 - only (1/2) is present, 2 - only (3/4) is present, 3 - (1/2) and (3/4) present
#define MFD_IND_WPN_ROCKET_POD_1_4_STATE 6
#define MFD_IND_WPN_ROCKET_POD_2_3_STATE 7
#define MFD_IND_WPN_ACQ_BOX 8

// 1-indexed (from top) selected burst limit
#define MFD_IND_WPN_GUN_BURST_LIMIT 9
// 1-indexed (from top) selected burst limit
#define MFD_IND_WPN_RKT_SELECTED_INV 9
// 0 for SAL, 1 for RF
#define MFD_IND_WPN_MSL_SELECTED_TYPE 9
// 1-indexed missile channel selection for primary and alt
#define MFD_IND_WPN_SELECTED_PRI_CH 10
#define MFD_IND_WPN_SELECTED_ALT_CH 11
#define MFD_IND_WPN_CMS_MODE_TYPE 12
//Msl trajectory
#define MFD_IND_WPN_POPOUT_MENU 13
#define MFD_IND_WPN_POPOUT 14
//Weapons failures
#define MFD_IND_WPN_CANNON_FAILURE 15
#define MFD_IND_WPN_PYLON_1_4_FAILURE 16
#define MFD_IND_WPN_PYLON_2_3_FAILURE 17
// 0 - no menu, 1 - show CHAN selection for PRI, 2 - show CHAN selection for ALT
#define MFD_IND_WPN_MSL_MENU 19
// 1 when FCR sight is active and type is locked to RF
#define MFD_IND_WPN_MSL_TYPE_BARRIER 20
// RF MSL PWR selection: MSL_PWR_ALL / AUTO / NONE
#define MFD_IND_WPN_MSL_PWR 21
// This crew station's missile MODE, its index in MSL_MODES: 0 NORM, 1 MAN, 2 RIPL
#define MFD_IND_WPN_MSL_MODE 22


#define MFD_TEXT_IND_WPN_ACQ_SRC 0
#define MFD_TEXT_IND_WPN_SIGHT 1
#define MFD_TEXT_IND_WPN_CMS_QTY 2
//HIDAS: the flare total, over the chaff total in MFD_TEXT_IND_WPN_CMS_QTY
#define MFD_TEXT_IND_WPN_CMS_FL 23
#define MFD_TEXT_IND_WPN_ROCKET_POD_1_4_TEXT 3
#define MFD_TEXT_IND_WPN_ROCKET_POD_2_3_TEXT 4
#define MFD_TEXT_IND_WPN_GUN_ROUNDS 5
#define MFD_TEXT_IND_WPN_LRFD_CODE 6
#define MFD_TEXT_IND_WPN_LST_CODE 7

#define MFD_TEXT_IND_WPN_RKT_INV_1_NAME 8
#define MFD_TEXT_IND_WPN_RKT_INV_2_NAME 9
#define MFD_TEXT_IND_WPN_RKT_INV_3_NAME 10
#define MFD_TEXT_IND_WPN_RKT_INV_4_NAME 11
#define MFD_TEXT_IND_WPN_RKT_INV_5_NAME 12
#define MFD_TEXT_IND_WPN_RKT_INV_1_QTY 13
#define MFD_TEXT_IND_WPN_RKT_INV_2_QTY 14
#define MFD_TEXT_IND_WPN_RKT_INV_3_QTY 15
#define MFD_TEXT_IND_WPN_RKT_INV_4_QTY 16
#define MFD_TEXT_IND_WPN_RKT_INV_5_QTY 17
#define MFD_TEXT_IND_WPN_RKT_TOT_QTY 18
#define MFD_TEXT_IND_WPN_RKT_SALVO 19
#define MFD_TEXT_IND_WPN_MANRNG 20
#define MFD_TEXT_IND_WPN_GUN_MODE 21
#define MFD_TEXT_IND_WPN_MSL_MODE 22

#define MFD_TEXT_IND_WPN_MSL_TRAJ 10
#define MFD_TEXT_IND_WPN_MSL_PRI_CODE 11
#define MFD_TEXT_IND_WPN_MSL_ALT_CODE 12
#define MFD_TEXT_IND_WPN_MSL_CHAN_1_CODE 13
#define MFD_TEXT_IND_WPN_MSL_CHAN_2_CODE 14
#define MFD_TEXT_IND_WPN_MSL_CHAN_3_CODE 15
#define MFD_TEXT_IND_WPN_MSL_CHAN_4_CODE 16
#define MFD_TEXT_IND_WPN_MSL_SAL_SEL 17
//Text on selected missile
#define MFD_TEXT_IND_WPN_MSL_IMAGE_LINE_1 18
#define MFD_TEXT_IND_WPN_MSL_IMAGE_LINE_2 19

//TSD Root page indices
#define MFD_IND_TSD_ROOT_SHOW_WPT_DATA_CURRTE 0
#define MFD_IND_TSD_ROOT_RJAM 1
// A received message that REC stores
#define MFD_IND_TSD_ROOT_REC 2

#define MFD_TEXT_IND_TSD_ROOT_ENDR 0
#define MFD_TEXT_IND_TSD_ROOT_WPDEST 1
#define MFD_TEXT_IND_TSD_ROOT_GROUNDSPEED 2
#define MFD_TEXT_IND_TSD_ROOT_WPDIST 3
#define MFD_TEXT_IND_TSD_ROOT_WPETA 4
#define MFD_TEXT_IND_TSD_ROOT_WIND 5
//deconflict with show page

//TSD Show page indices
#define MFD_IND_TSD_SHOW_WPT_DATA_CURRTE 0
#define MFD_IND_TSD_SHOW_ENEMY_UNITS 1
#define MFD_IND_TSD_SHOW_FRIENDLY_UNITS 2
#define MFD_IND_TSD_SHOW_RLWR 3
#define MFD_IND_TSD_SHOW_PLAN_TGTS 4
#define MFD_IND_TSD_SHOW_CTRLM 5
#define MFD_IND_TSD_SHOW_SHOT 6
#define MFD_IND_TSD_SHOW_HAZ 7
#define MFD_IND_TSD_SHOW_WIND 8
#define MFD_IND_TSD_SHOW_ENDR 9
#define MFD_IND_TSD_ASE_FOOTPRINT 10
#define MFD_IND_TSD_SHOW_INACTIVE_ZONES 11
#define MFD_IND_TSD_SHOW_AREAS 12
#define MFD_IND_TSD_SHOW_LINES 29
// Shares 30 with ZN, which is a different subpage
#define MFD_IND_TSD_SHOW_OBST 30
// The ACQ list's first slot: it is only drawn on the top level (fza_mpd_fnc_pageTSDDraw)
#define MFD_IND_TSD_SHOW_RFI 31

#define MFD_IND_TSD_OPEN_POPOUT 13
#define MFD_IND_TSD_ACQ_BOX 14
#define MFD_IND_TSD_CTR 15
#define MFD_IND_TSD_HSI 16
#define MFD_IND_TSD_SCALE_BOXES 17
#define MFD_IND_TSD_PHASE 18
#define MFD_IND_TSD_SUBPAGE 19
// The map frozen (FRZ, CAQ, PAN): the flag, the heading the map is drawn at, CAQ choosing, and the live ownship's place and
// turn over the frozen map
#define MFD_IND_TSD_FROZEN       20
#define MFD_IND_TSD_HSI_HDG      21
#define MFD_IND_TSD_CAQ          22
#define MFD_IND_TSD_OWNSHIP_X    23
#define MFD_IND_TSD_OWNSHIP_Y    24
#define MFD_IND_TSD_OWNSHIP_ROT  25
// The MPD cursor is on a point it can choose, drawn over a black circle in the cursor's centre
#define MFD_IND_TSD_CURSOR_POINT 26
// ZOOM: the map 20 percent larger about the ownship
#define MFD_IND_TSD_ZOOM         27
// The MPD cursor is over the map, where it chooses points and pans
#define MFD_IND_TSD_CURSOR_MAP   28

#define MFD_TEXT_IND_TSD_ACQ_SRC 19
//The bearing to the active waypoint, on every subpage: RTM's text runs to 37 and the ACQ list's is 38
#define MFD_TEXT_IND_TSD_WPT_HDG 39

// ZN, local to subpage 6
#define MFD_IND_TSD_ZN_VARIANT    0
#define MFD_IND_TSD_ZN_OPT        1
#define MFD_IND_TSD_ZN_DRAW       2
#define MFD_IND_TSD_ZN_NF_SINGLE  3
#define MFD_IND_TSD_ZN_FCR_POWER  4
#define MFD_IND_TSD_ZN_ANY        5
#define MFD_IND_TSD_ZN_SEL        12
#define MFD_IND_TSD_ZN_EDIT       29
#define MFD_IND_TSD_ZN_TYPE       30
// The eight zones' states on NF SEL and ASN: 0 empty, 1 drawn, 2 active
#define MFD_IND_TSD_ZN_SLOTS      [1, 2, 3, 4, 5, 6, 7, 11]
#define MFD_IND_TSD_ZN_SLOT_1     1
#define MFD_IND_TSD_ZN_SLOT_2     2
#define MFD_IND_TSD_ZN_SLOT_3     3
#define MFD_IND_TSD_ZN_SLOT_4     4
#define MFD_IND_TSD_ZN_SLOT_5     5
#define MFD_IND_TSD_ZN_SLOT_6     6
#define MFD_IND_TSD_ZN_SLOT_7     7
#define MFD_IND_TSD_ZN_SLOT_8     11

#define MFD_TEXT_IND_TSD_ZN_COUNT 0
#define MFD_TEXT_IND_TSD_ZN_SEL   1
#define MFD_TEXT_IND_TSD_ZN_DEL   2
// The eight zones' labels on NF SEL and ASN, 0-7
#define MFD_TEXT_IND_TSD_ZN_SLOT_1 0
// The PAN page: the pan heading, the last POINT panned to, and the route's next and last waypoints from the pan location
#define MFD_TEXT_IND_TSD_PAN_HDG      20
#define MFD_TEXT_IND_TSD_PAN_POINT    21
#define MFD_TEXT_IND_TSD_PAN_NEXT_WPT 22
#define MFD_TEXT_IND_TSD_PAN_LAST_WPT 23

//TSD RPT page indices: the report, the one of ALL and OWN or PRI selected, from 1, whether it is asked for, and REPLY on AUTO
#define MFD_IND_TSD_RPT_REPORT 1
#define MFD_IND_TSD_RPT_OPTION 2
#define MFD_IND_TSD_RPT_QUERY  3
#define MFD_IND_TSD_RPT_REPLY  4
#define RPT_BDA  1
#define RPT_TGT  2
#define RPT_PP   3
#define RPT_FARM 4
#define RPT_ALL  1
#define RPT_ONE  2

//The members to send to (pages\com\subscribers.hpp), never with the ACQ list, which has the same indices: SEND shown, then for each member
//0 none, 1 there, 2 chosen, and the call signs
#define MFD_IND_SUBS_SEND 31
//32 to 38
#define MFD_IND_SUBS      32
//31 to 37
#define MFD_TEXT_IND_SUBS 31

//TSD WPT page indices
#define MFD_IND_TSD_WPT_VARIANT 0
#define MFD_IND_TSD_WPT_ADD_TYPE 1

//TSD RTE page indices
#define MFD_IND_TSD_RTE_VARIANT         0
#define MFD_IND_TSD_RTE_TEXT_POINTS     1
#define MFD_IND_TSD_RTE_END_INDEX       2
#define MFD_IND_TSD_RTE_POINT           3
#define MFD_IND_TSD_RTE_POINTEDIT       4
#define MFD_IND_TSD_RTE_RVW_INDEX       5

#define MFD_TEXT_IND_TSD_RTE_CURPNT     0
#define MFD_TEXT_IND_TSD_RTE_POINT_R5   1
#define MFD_TEXT_IND_TSD_RTE_POINT_R4   2
#define MFD_TEXT_IND_TSD_RTE_POINT_R3   3
#define MFD_TEXT_IND_TSD_RTE_POINT_R2   4
#define MFD_TEXT_IND_TSD_RTE_NAME_T1    5
#define MFD_TEXT_IND_TSD_RTE_NAME_T2    6
#define MFD_TEXT_IND_TSD_RTE_NAME_T3    7
#define MFD_TEXT_IND_TSD_RTE_NAME_T4    8
#define MFD_TEXT_IND_TSD_RTE_NAME_T5    9

#define MFD_TEXT_IND_TSD_RTE_RVW_DETAILS_1 16
#define MFD_TEXT_IND_TSD_RTE_RVW_DETAILS_2 17
#define MFD_TEXT_IND_TSD_RTE_RVW_DETAILS_3 18

// The RTM page (RTE variant 7): five routes a page. Text 19 and 38 belong to ACQ.
#define MFD_IND_TSD_RTM_PAGE            1
#define MFD_IND_TSD_RTM_CURRENT         2
#define MFD_IND_TSD_RTM_DELETE          3
#define MFD_IND_TSD_RTM_CONFIRM         4

#define MFD_TEXT_IND_TSD_RTM_COL_1      0
#define MFD_TEXT_IND_TSD_RTM_COL_2      6
#define MFD_TEXT_IND_TSD_RTM_COL_3      12
#define MFD_TEXT_IND_TSD_RTM_COL_4      20
#define MFD_TEXT_IND_TSD_RTM_COL_5      26
#define MFD_TEXT_IND_TSD_RTM_COLS       [0, 6, 12, 20, 26]
#define MFD_TEXT_IND_TSD_RTM_NAME_1     32
#define MFD_TEXT_IND_TSD_RTM_PAGE       37
#define MFD_TEXT_IND_TSD_RTM_CONFIRM    18

#define MFD_TEXT_IND_TSD_WPT_CURRENT_POINT 0
#define MFD_TEXT_IND_TSD_WPT_DETAILS_1 1
#define MFD_TEXT_IND_TSD_WPT_DETAILS_2 2
#define MFD_TEXT_IND_TSD_WPT_DETAILS_3 3
#define MFD_TEXT_IND_TSD_WPT_CURRENT_POINT_ID 4

//TSD THRT page indices
#define MFD_IND_TSD_THRT_VARIANT 0
#define MFD_IND_TSD_THRT_ADD_TYPE 1

// FCR Indices
//--User value
#define MFD_IND_FCR_ANIM        0
#define MFD_IND_FCR_SCAN_TYPE   1
#define MFD_IND_FCR_ACQ_BOX     2
#define MFD_IND_FCR_MODE        3
#define MFD_IND_FCR_ATM_BLOCK   4
#define MFD_IND_FCR_LINE_SHOW   5
#define MFD_IND_FCR_CSCOPE      6
#define MFD_IND_FCR_ARROW_L     7
#define MFD_IND_FCR_ARROW_R     8
#define MFD_IND_FCR_FOV_X       9
#define MFD_IND_FCR_FOV_Y       10
#define MFD_IND_FCR_CUEDLOS_X   11
#define MFD_IND_FCR_CUEDLOS_Y   12
#define MFD_IND_FCR_CENTERLINE  13
#define MFD_IND_FCR_PREV_CENTER 14
#define MFD_IND_FCR_COMMAND_HEADING  15
#define MFD_IND_FCR_ALTERNATE_SENSOR 16
#define MFD_IND_FCR_TPM_WIDE         17
#define MFD_IND_FCR_SCAN_SIZE        18
#define MFD_IND_FCR_TPM_OBS_SHOW     20
#define MFD_IND_FCR_ATM_SECTOR_ROT   21
// TGT is shown: there are targets to store, or it is selected (fza_mpd_fnc_fcrTgtDraw)
#define MFD_IND_FCR_TGT_AVAIL        22
#define MFD_IND_FCR_SIGHT_FCR        23
// Display zoom: 0 off, 1 choosing the area with the cursor, 2 zoomed
#define MFD_IND_FCR_ZOOM             24
// The MPD cursor is on a target symbol it can choose, drawn over a black circle in the cursor's centre
#define MFD_IND_FCR_CURSOR_TARGET    25
// The MPD cursor is over the FCR target area (fza_mpd_fnc_cursorInArea)
#define MFD_IND_FCR_CURSOR_AREA      26
// TGT: the cursor stores the FCR targets it picks, with the store status window (fza_mpd_fnc_fcrTgtDraw)
#define MFD_IND_FCR_TGT_MODE         27
// RF HO: 0 closed, 1 choosing who to hand the NTS over to, 2 the same with a notice, -1 the FCR sight on a target handed
// over to an aircraft without a radar (fza_mpd_fnc_fcrRfhoDraw)
#define MFD_IND_FCR_RFHO             28

#define MFD_IND_FCR_INSTALLED 19

//--User text
#define MFD_TEXT_IND_FCR_COUNT 0
#define MFD_TEXT_IND_FCR_SSS   1
#define MFD_TEXT_IND_FCR_RRS   2
#define MFD_TEXT_IND_FCR_SS    3
#define MFD_TEXT_IND_FCR_WC    4
#define MFD_TEXT_IND_FCR_ACQ_SRC 5
// TGT's store status window: the next target file address, and the ones stored since TGT was selected
#define MFD_TEXT_IND_FCR_TGT_NEXT   12
#define MFD_TEXT_IND_FCR_TGT_LIST_1 13
#define MFD_FCR_TGT_LIST_LINES      17
#define MFD_TEXT_IND_FCR_RFHO       30
#define MFD_TEXT_IND_FCR_WS    6
// TPM-specific text slots (slots 7-9, only used when MFD_IND_FCR_MODE == FCR_DISP_MODE_TPM)
#define MFD_TEXT_IND_FCR_TPM_PROF  7
#define MFD_TEXT_IND_FCR_TPM_CLR   8
#define MFD_TEXT_IND_FCR_TPM_OBS   9
#define MFD_TEXT_IND_FCR_TPM_LINES 10
#define MFD_TEXT_IND_FCR_TPM_ELEV  11

//ASE Indices
#define MFD_IND_ASE_CHAFF_STATE  0
#define MFD_IND_ASE_RLWR_PWR     1
#define MFD_IND_ASE_IRJAM_PWR    2
#define MFD_IND_ASE_IRJAM_STATE  3
#define MFD_IND_ASE_RJAM_STATE   4
#define MFD_IND_ASE_AUTOPAGE     5
#define MFD_IND_ASE_BRITISH      6
#define MFD_IND_ASE_AMERICAN     7
#define MFD_IND_ASE_RJAM_XMIT    8
//--HIDAS
#define MFD_IND_ASE_CMDS_MODE    9
#define MFD_IND_ASE_VOICE        10
//Cartridges left: 0 over half, 1 half or less, 2 empty
#define MFD_IND_ASE_FLARE_L_QTY  11
#define MFD_IND_ASE_FLARE_R_QTY  12
#define MFD_IND_ASE_CHAFF_QTY    20
//ASE count of 10 or more
#define MFD_IND_ASE_COUNT_WIDE   21
//--RFI
//0 no FCR mast, 1 off, 2 on
#define MFD_IND_ASE_RFI_PWR      22
//0 barriered, 1 available, 2 choosing
#define MFD_IND_ASE_CAQ          23
//13-19 and 24-38 are free: the tracking lines are drawn by the page's browser (fza_mpd_fnc_pageASEHtmlDraw), and the
//ASE page has no ACQ list

//--Text
#define MFD_TEXT_IND_ASE_CHAFF_COUNT 0
#define MFD_TEXT_IND_ASE_RLWR_COUNT  1
#define MFD_TEXT_IND_ASE_FLARE_L     3
#define MFD_TEXT_IND_ASE_FLARE_R     4
#define MFD_TEXT_IND_ASE_CHAFF       5
#define MFD_TEXT_IND_ASE_FL_TOTAL    6
#define MFD_TEXT_IND_ASE_CH_TOTAL    7
#define MFD_TEXT_IND_ASE_COUNT       8
#define MFD_TEXT_IND_ASE_RFI_COUNT   9
#define MFD_TEXT_IND_ASE_WPT_HDG     10

//--HIDAS threat rings, by threat state: search, then acquisition, track, launch
#define MPD_ASE_RING_OUTER 0.325
#define MPD_ASE_RING_3     0.255
#define MPD_ASE_RING_2     0.185
#define MPD_ASE_RING_1     0.115
// Tracking lines' outer ends: just inside the RLWR symbols, and out to the RFI symbols outside the footprint
#define MPD_ASE_LINE_RLWR  0.25
#define MPD_ASE_LINE_RFI   0.321
//RLWR and RFI threat symbols on each format, tuned live with fza_mpd_fnc_threatSymbolTune:
//[size, text height (both multipliers), characters moved in (of the symbol), RFI symbols' place: ASE ring radius, TSD
//square's distance from the page edge, FCR extra distance out from the scan sector]. The ASE page and FCR draw their
//symbols as the TSD does, with the TSD's first three; only their RFI symbols' place is their own.
#define MPD_THREAT_TUNE_ASE [1, 1, 0, 0.36]
#define MPD_THREAT_TUNE_TSD [1, 1, 0.08, 0.147]
#define MPD_THREAT_TUNE_FCR [1, 1.1, 0.06, 0]

#define MFD_TEXT_IND_FREQ_A 0
#define MFD_TEXT_IND_FREQ_B 1
#define MFD_TEXT_IND_FREQ_C 2
#define MFD_TEXT_IND_FREQ_D 3
#define MFD_TEXT_IND_FREQ_E 4
#define MFD_TEXT_IND_FREQ_F 5
#define MFD_TEXT_IND_FREQ_G 6
#define MFD_TEXT_IND_FREQ_H 7
#define MFD_TEXT_IND_FREQ_J 8
#define MFD_TEXT_IND_FREQ_K 9
#define MFD_TEXT_IND_FREQ_L 10
#define MFD_TEXT_IND_FREQ_M 11
#define MFD_TEXT_IND_FREQ_N 12
#define MFD_TEXT_IND_FREQ_P 13
#define MFD_TEXT_IND_FREQ_Q 14
#define MFD_TEXT_IND_FREQ_R 15

#define MFD_IND_CODE_SELECTED 0
//0 - LRFD, 1 - LST
#define MFD_IND_CODE_SET 1

// Must be same as MFD_IND_CODE_SELECTED
#define MFD_IND_CHAN_SELECTED 0
//0-1, 1-2, 2-3, 3-4
#define MFD_IND_CHAN 1
//Perf page
//--Conditions & Weight
#define MFD_TEXT_IND_PERF_PA  0
#define MFD_TEXT_IND_PERF_FAT 1
#define MFD_TEXT_IND_PERF_GWT 2
//--Hover Torque (TQ)
#define MFD_TEXT_IND_PERF_HVR_TQ_IGE_OGE     3
#define MFD_TEXT_IND_PERF_GO_NOGO_TQ_IGE_OGE 4
#define MFD_TEXT_IND_PERF_IND_TQ          5
//--Max Gross Weight
#define MFD_TEXT_IND_PERF_MAXGWT_DE_IGE 6
#define MFD_TEXT_IND_PERF_MAXGWT_DE_OGE 7
#define MFD_TEXT_IND_PERF_MAXGWT_SE_IGE 18
#define MFD_TEXT_IND_PERF_MAXGWT_SE_OGE 19
//--Max Torque (TQ)
#define MFD_TEXT_IND_PERF_MAX_TQ_DE 8
#define MFD_TEXT_IND_PERF_MAX_TQ_SE 9
//--Cruise
#define MFD_TEXT_IND_PERF_MAX_RNG_END_TQ 10
#define MFD_TEXT_IND_PERF_MAX_RNG_END_FF 11
//--TAS
#define MFD_TEXT_IND_PERF_VNE     12
#define MFD_TEXT_IND_PERF_VSSE    13
#define MFD_TEXT_IND_PERF_RNG_SPD 14
#define MFD_TEXT_IND_PERF_END_SPD 15
//--Wind Speed & Direction
#define MFD_TEXT_IND_PERF_WIND 16
//--CG
#define MFD_TEXT_IND_PERF_CG   17

//1 while the gross weight is above that maximum gross weight
#define MFD_IND_PERF_MAXGWT_DE_IGE 0
#define MFD_IND_PERF_MAXGWT_DE_OGE 1
#define MFD_IND_PERF_MAXGWT_SE_IGE 2
#define MFD_IND_PERF_MAXGWT_SE_OGE 3
//0 normal, 1 in a timed range, 2 past the maximum
#define MFD_IND_PERF_MAX_TQ_DE_RANGE 4
#define MFD_IND_PERF_MAX_TQ_SE_RANGE 5
#define MFD_IND_PERF_IND_TQ_RANGE    6

//DTU Page
#define MFD_IND_DTU_SUBPAGE 0
#define MFD_IND_DTU_LOAD_STATUS 1
#define MFD_DTU_LOADING 0
#define MFD_DTU_LOAD_COMPLETE 1

#define MFD_TEXT_DTU_DATE 19

//A/C Util Page
#define MFD_IND_ACUTIL_PITCH 0
#define MFD_IND_ACUTIL_ROLL  1
#define MFD_IND_ACUTIL_YAW   2
#define MFD_IND_ACUTIL_COLL  3
#define MFD_IND_ACUTIL_TRIM  4

//abr pages
#define MFD_IND_ABR_PAGE 0
#define MFD_IND_ABR_PAGENUM 1
#define MFD_ABR_NUMPAGES 3


//COORD pages
#define MFD_IND_COORD_PAGE_TYPE 0
#define MFD_IND_COORD_PAGE_POINT 1
#define MFD_IND_COORD_PAGE_SHOTDEL 2
#define MFD_IND_COORD_FARM_TYPE 3
#define MFD_IND_COORD_FARM_OPEN 4

#define MFD_TEXT_COORD_PAGENUM 0

//Version Page
//0-32 IN USE FOR ADDON NAMES
#define MFD_TEXT_VER_PAGESTR 39

#define MFD_IND_VER_PAGENUM 33


#define MFD_TEXT_COORD_LINE_0 2
#define MFD_TEXT_COORD_LINE_1 3
#define MFD_TEXT_COORD_LINE_2 4
#define MFD_TEXT_COORD_LINE_3 5
#define MFD_TEXT_COORD_LINE_4 6
#define MFD_TEXT_COORD_LINE_5 7
#define MFD_TEXT_COORD_LINE_6 8
#define MFD_TEXT_COORD_LINE_7 9
#define MFD_TEXT_COORD_LINE_8 10
#define MFD_TEXT_COORD_LINE_9 11
#define MFD_TEXT_COORD_LINE_10 12
#define MFD_TEXT_COORD_LINE_11 13
#define MFD_TEXT_COORD_LINE_12 14
#define MFD_TEXT_COORD_LINE_13 15
#define MFD_TEXT_COORD_LINE_14 16
#define MFD_TEXT_COORD_LINE_15 17
#define MFD_TEXT_COORD_LINE_16 18
#define MFD_TEXT_COORD_LINE_17 19
#define MFD_TEXT_COORD_FARM_TYPE 20

//COM and NET pages, which share their slots: twelve cells of two lines, L1 to L6 then R1 to R6 (fza_comms_fnc_mpdCells),
//the preset's window and the crew's own call sign
#define MFD_IND_COM_SUBPAGE   0
//The boxed cell: 0 none, 1 to 12
#define MFD_IND_COM_SELECTED  1
//The preset's window: 0 none, or its primary radio, 1 VHF, 2 UHF, 3 FM1, 4 FM2
#define MFD_IND_COM_PRIMARY   2
#define MFD_IND_COM_GUARD_VHF 3
#define MFD_IND_COM_GUARD_UHF 4
//The DTC brought a preset directory
#define MFD_IND_COM_PRESET_DIR 5
//A multi-state button's list: open, and the option selected, from 1
#define MFD_IND_COM_OPTIONS   6
#define MFD_IND_COM_OPTION    7
#define MFD_IND_COM_TEAM      8
#define MFD_IND_COM_PRI       9
#define MFD_IND_COM_ACK       10
#define MFD_IND_COM_PAGED     11
#define MFD_IND_COM_STORE     12
//13 to 24, one per cell: 1 dimmed, 2 white with an arrow, 3 green with the arrow
#define MFD_IND_COM_DIM       13
//The preset has a net, and so has the one in the window
#define MFD_IND_COM_ASSIGNED  25
#define MFD_IND_COM_WINDOW_NET 26
//A directory is searched: how many characters are shown of what for
#define MFD_IND_COM_SEARCH    27
#define MFD_IND_COM_NO_MATCH  28
// The characters in the selected cell, for the box round it (pages\com_bones.hpp)
#define MFD_IND_COM_BOX       29
//0 to 23
#define MFD_TEXT_IND_COM_CELL   0
//24 to 30
#define MFD_TEXT_IND_COM_WINDOW 24
#define MFD_TEXT_IND_COM_NOTICE 31
#define MFD_TEXT_IND_COM_PAGE   32
#define MFD_TEXT_IND_COM_ID     33
#define MFD_TEXT_IND_COM_MEMBERS 34
#define MFD_TEXT_IND_COM_OWN    35
#define MFD_TEXT_IND_COM_SEARCH 36
#define COM_SUB_PRESETS 0
#define COM_SUB_MAN     1
#define COM_SUB_UTIL    2
#define COM_SUB_DIR     3
#define NET_SUB_MEMBERS 0
#define NET_SUB_EDIT    1
#define NET_SUB_MODEM   2
#define NET_SUB_DIR     3
#define NET_SUB_SUFFIX  4

//MSG page, in the same slots. The chosen message: 0 none, 1 STORE, 2 RVW; and SEND shown
#define MFD_IND_MSG_CHOSEN 8
#define MFD_IND_MSG_SEND   9
//CURRENT MISSION: a file chosen, one each for areas, lines, laser codes and ALL. The cells' marks (fza_comms_fnc_mpdCells)
#define MFD_IND_MSG_FILE   13
#define MSG_SUB_REC     0
#define MSG_SUB_RVW     1
#define MSG_SUB_SEND    2
#define MSG_SUB_MISSION 3
#define MSG_SUB_TEXT    4

// PAGE INDEXES
#define MPD_PAGE_OFF  0
#define MPD_PAGE_MENU 1
#define MPD_PAGE_FLT  2
#define MPD_PAGE_WCA  3
#define MPD_PAGE_FUEL 4
#define MPD_PAGE_ENG  5
#define MPD_PAGE_WPN  6
#define MPD_PAGE_TSD  7
#define MPD_PAGE_DMS  8
#define MPD_PAGE_DTU  9
#define MPD_PAGE_FCR  10
#define MPD_PAGE_ASE  11
#define MPD_PAGE_CODE 12
#define MPD_PAGE_FREQ 13
#define MPD_PAGE_CHAN 14
#define MPD_PAGE_PERF 15
#define MPD_PAGE_ACUTIL 16
#define MPD_PAGE_ABR 17
#define MPD_PAGE_VER 18
#define MPD_PAGE_COORD 19
#define MPD_PAGE_FCRRMAP 20
#define MPD_PAGE_FCRTPM  21
#define MPD_PAGE_VID     22
#define MPD_PAGE_COM     23
#define MPD_PAGE_NET     24
#define MPD_PAGE_MSG     25

// MINIGAMES - each minigame gets its own FzaMpdPages entry + index; selected from the DMS page's IBIT button.
//#define MPD_PAGE_DOOM 28 //Reserved for DOOM Compat Addon - see fza_compat_doom
#define MPD_PAGE_MINIGAMES 29
#define MPD_PAGE_ASTEROIDS 30
#define MPD_PAGE_SPACEINVADERS 31
#define MPD_PAGE_PONG 32
#define MPD_PAGE_BREAKOUT 33
#define MPD_PAGE_LUNARLANDER 34
#define MPD_PAGE_BATTLESHIP 35
#define MPD_PAGE_TICTACTOE 36
#define MPD_PAGE_CONNECTFOUR 37
#define MPD_PAGE_ROCKPAPERSCISSORS 38
#define MPD_PAGE_CHECKERS 39

//DOOM Availability Selection
#define MFD_IND_MINIGAMES_DOOM_AVAILABLE 0


// VIDEO page (fza_mpd_fnc_pageVIDDraw)
#define MFD_IND_VID_VSEL      0
#define MFD_IND_VID_UNDERLAY  1
#define MFD_IND_VID_VIEW      2
#define MFD_IND_VID_SHARP     3
#define MFD_IND_VID_COLOR     4
#define MFD_IND_VID_SYMB      5
#define MFD_IND_VID_GS        6
#define MFD_TEXT_IND_VID_VSEL 0

// Video settings, per MPD (fza_mpd_fnc_videoState): [underlay, view, sharp, color, symb, g/s, VID knob, VSEL]
#define MPD_VIDEO_UNDERLAY 0
#define MPD_VIDEO_VIEW     1
#define MPD_VIDEO_SHARP    2
#define MPD_VIDEO_COLOR    3
#define MPD_VIDEO_SYMB     4
#define MPD_VIDEO_GS       5
#define MPD_VIDEO_KNOB     6
#define MPD_VIDEO_VSEL     7
// UNDERLAY R1-R6
#define MPD_VIDEO_SRC_TADS      0
#define MPD_VIDEO_SRC_CPG_SIGHT 1
#define MPD_VIDEO_SRC_CPG_HMD   2
#define MPD_VIDEO_SRC_PLT_SIGHT 3
#define MPD_VIDEO_SRC_PLT_HMD   4
#define MPD_VIDEO_SRC_NONE      5
// VIEW L1-L3
#define MPD_VIDEO_VIEW_WIDE 0
#define MPD_VIDEO_VIEW_NORM 1
#define MPD_VIDEO_VIEW_ZOOM 2
#define MPD_VIDEO_SHARP_MAX 4
// The video and its symbology are raised by this many format units (480 to the MPD height), so the format's bottom
// clears the screen edge; video.css raises the format the same
#define MPD_VIDEO_RAISE 14

// BRT and DAY/NIGHT/MONO knobs, per crew station and MPD (fza_mpd_fnc_viewState): [brt 0-1, mode]
#define MPD_VIEW_BRT  0
#define MPD_VIEW_MODE 1
#define MPD_MODE_DAY   0
#define MPD_MODE_NIGHT 1
#define MPD_MODE_MONO  2
// Display level over the BRT knob's travel; NIGHT and MONO share the lower, finer range
#define MPD_LEVEL_DAY   [0.3, 1]
#define MPD_LEVEL_NIGHT [0.02, 0.7]
// The native colours let level ^ this through: their lines glow far past full white (emissive 20), so a linear cut barely
// shows. The picture layer (video, HTML pages, icons) lets the level itself through, which matches them
#define MPD_LEVEL_GAMMA 3

#define BOOLTONUM [0,1] select
// Acquisition source list (fza_mpd_fnc_acqHandleControl): open on the left/right MPD, not offset, as page text
// everywhere is hidden under it (MPD_ACQ_COVERS); then per option on the pages with an ACQ button, 0 hidden,
// 1 listed, 2 selected
#define MFD_IND_MASK_L        12
#define MFD_IND_MASK_R        13
#define MFD_IND_ACQ_OPEN_L    10
#define MFD_IND_ACQ_OPEN_R    11
#define MFD_IND_ACQ_OPT_PHS   31
#define MFD_IND_ACQ_OPT_GHS   32
#define MFD_IND_ACQ_OPT_SKR   33
#define MFD_IND_ACQ_OPT_RFI   34
#define MFD_IND_ACQ_OPT_FCR   35
#define MFD_IND_ACQ_OPT_FXD   36
#define MFD_IND_ACQ_OPT_TADS  37
// B5, the crew station's coordinate point, and its name
#define MFD_IND_ACQ_OPT_POINT 38
#define MFD_TEXT_IND_ACQ_POINT 38
// The crew station's MPD cursor (fza_mpd_fnc_cursorUpdate), not offset: its X from 1 to 2 on the left MPD, 3 to 4 on
// the right, 0 while on neither; and its Y
#define MFD_IND_CURSOR_X      18
#define MFD_IND_CURSOR_Y      19
// Per MPD, on every page: 100 + the VAB the cursor is on there, whose labels are drawn bold (headers\cursor.h), else 0
#define MFD_IND_CURSOR_VAB    39

#define MFD_INDEX_OFFSET(num) (([MFD_OFFSET_L, MFD_OFFSET_R] select _mpdIndex) + (num))

#endif
