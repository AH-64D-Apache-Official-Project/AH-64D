#define COMMS_VHF 0
#define COMMS_UHF 1
#define COMMS_FM1 2
#define COMMS_FM2 3
#define COMMS_RADIO_COUNT 4
#define COMMS_RADIO_NAMES ["VHF", "UHF", "FM1", "FM2"]
#define COMMS_RADIO_SHORT ["VH", "UH", "F1", "F2"]
#define COMMS_RADIO_LETTERS ["V", "U", "F1", "F2"]

// The radios' tuning ranges, MHz, and the step between frequencies
#define COMMS_BANDS [[116, 151.975], [225, 399.975], [30, 87.975], [30, 87.975]]
#define COMMS_STEP 0.025
#define COMMS_GUARD_VHF 121.5
#define COMMS_GUARD_UHF 243

// Transmitting power, milliwatts
#define COMMS_POWER [10000, 10000, 10000, 10000]
// FM1's amplifier: low, normal, high and off
#define COMMS_FM1_POWER [2500, 10000, 40000, 10000]
#define COMMS_FM1_LOW 0
#define COMMS_FM1_NORM 1
#define COMMS_FM1_HIGH 2
#define COMMS_FM1_OFF 3

// fza_comms_radio_<n>: [current, last], each a tuning
#define TUNE_FREQ 0
#define TUNE_NAME 1
#define TUNE_PRESET 2
#define TUNE_NET 3
#define COMMS_PRESET_NONE 0
#define COMMS_NET_NONE 0

// fza_comms_preset_<n>, and what fza_comms_fnc_preset returns. The frequencies are in the radios' order, and the primary
// radio is one of them
#define PRESET_COUNT 10
#define PRESET_BATTALION 1
#define PRESET_GROUND 7
// The first eight presets can have a Longbow net, which has the preset's number
#define NET_COUNT 8
// What a net fills its open slots with: nothing, every friendly Apache in the mission, or those of A, B or C company (2 to
// 4). Until a DTC says otherwise, the first four presets have a net, each filled with what has its number
#define NET_FILL_NONE 0
#define NET_FILL_ALL 1
#define NET_FILL_LAST 4
#define NET_FILL_START(net) ([NET_FILL_NONE, net] select ((net) <= NET_FILL_LAST))
// What the ten presets are until the crew or a DTC changes them
#define PRESET_UNITS ["1 BN", "A/1 BN", "B/1 BN", "C/1 BN", "GFC/JTAC", "FIRES", "GND", "TWR", "FARP", "ABN/CAN"]
#define PRESET_CALLSIGNS ["1BN", "A1BN", "B1BN", "C1BN", "JTAC", "FIRES", "GND", "TWR", "FARP", "ABN"]
#define PRESET_UNIT 0
#define PRESET_CALLSIGN 1
#define PRESET_VHF 2
#define PRESET_UHF 3
#define PRESET_FM1 4
#define PRESET_FM2 5
#define PRESET_PRIMARY 6
#define PRESET_NET 7
#define PRESET_FIELDS 8
#define UNIT_LENGTH 8

// fza_comms_presetDir: the DTC's preset directory, apart from the ten on the COM page, which any of it can replace. Each
// is [fields set, as in fza_comms_preset_<n>, net]. The net is [] where the DTC says nothing, [false] for none, or
// [true, slots, auto, roles, modem]
#define PRESET_ITEMS 60
#define PRESET_PAGE_CELLS 10
#define ITEM_SET 0
#define ITEM_NET 1
// What fza_comms_fnc_presetItem returns after a preset's fields
#define ITEM_MEMBERS 8
// fza_comms_suffixes: the DTC's texts for the SUFFIX page, "" where it says nothing
#define SUFFIX_COUNT 99
#define SUFFIX_LENGTH 18
#define SUFFIX_PAGE_CELLS 12
// fza_comms_names: [helicopter or objNull, call sign, subscriber ID, suffix] of each member that has one
// fza_comms_planned: [call sign, subscriber ID] of each member the DTC brings. The aircraft with that ID is that member,
// and keeps the call sign it has unless fza_comms_callSigns is true
#define PLANNED_MEMBERS 100

// fza_comms_member: [call sign, subscriber ID, source]
#define MEMBER_CALLSIGN 0
#define MEMBER_ID 1
#define MEMBER_SOURCE 2
#define SOURCE_AUTO "AUTO"
#define SOURCE_DTC "DTC"
#define SOURCE_CREW "CREW"
#define CALLSIGN_LENGTH 5
// A group named after a company, and how its aircraft's call signs start
#define COMPANY_NAMES [["ALPHA", "ALP"], ["BRAVO", "BRV"], ["CHARLIE", "CHR"]]
#define PLATOON_AIRCRAFT 8
#define CALLSIGN_MIN 3

// What fza_comms_fnc_directory returns for each aircraft
#define DIR_HELI 0
#define DIR_CALLSIGN 1
#define DIR_ID 2
#define DIR_CREW 3

// What fza_comms_fnc_net returns for each slot
#define NET_HELI 0
#define NET_CALLSIGN 1
#define NET_ID 2
#define NET_TEAM 3
#define NET_PRI 4
#define NET_SLOTS 15
// Primary members, the ones reports are sent to, besides this aircraft
#define NET_PRI_MAX 7
// fza_comms_netRoles_<n>: [helicopter or objNull, call sign, subscriber ID, team member, primary] of each. Primary until
// the crew says, while there is room
#define PRI_AUTO -1
#define PRI_OFF 0
#define PRI_ON 1

#define COMMS_ICS_PTT 0
#define COMMS_ICS_VOX 1
#define COMMS_ICS_HOT 2

// The triangles on a UFD radio row: 3 x the player's crew station + the other one
#define UFD_MARK_NONE 0
#define UFD_MARK_MONITORED 1
#define UFD_MARK_RTS 2

// How far down a volume knob stops a radio being monitored
#define COMMS_KNOB_OFF 0.02
#define COMMS_KNOB_START 0.9
// How far above the weakest signal a radio picks up one has to be to get past its squelch, dB, and the same with it off
#define COMMS_SQUELCH_ON 3
#define COMMS_SQUELCH_OFF -12
// How long a squelch switch is held over before it springs back, seconds
#define COMMS_SQUELCH_SPRING 0.25
#define ACRE_CHANNELS 100
// How long a rack's radio is taken to be the same one, seconds
#define ACRE_RADIO_KEPT 2
#define COMMS_SYNC_INTERVAL 0.5
#define COMMS_DIRECTORY_INTERVAL 1
// ACRE makes a carried radio the current one whenever it registers it, which can be just after boarding
#define COMMS_SELECT_HOLD 15
// One of ACRE's push to talk keys is held
#define ACRE_KEY_HELD ((missionNamespace getVariable ["ACRE_ACTIVE_PTTKEY", -2]) in [-1, 0, 1, 2])
// How long a page's notice stays, seconds
#define COMMS_NOTICE_TIME 8
#define COMMS_DRAW_INTERVAL 0.25
// How long a member put in a net has to get there, as another machine may have to do it, seconds
#define NET_EDIT_WAIT 3
// Members on a page of the net and of the directory, and how much of a name fits beside a call sign
#define NET_PAGE_CELLS 10
#define DIR_PAGE_CELLS 8
#define COM_NAME_LENGTH 8
// How much of a search is shown under SRCH
#define SEARCH_SHOWN 6
// Names in the directory's two windows
#define REVIEW_LENGTH 32
#define REPLACE_LENGTH 11

// What is sent to another aircraft (fza_comms_fnc_msgSend)
#define MSG_ID 0
#define MSG_TYPE 1
#define MSG_FROM 2
#define MSG_CALLSIGN 3
#define MSG_FREQ 4
#define MSG_RADIO 5
#define MSG_DATA 6
// The machine to acknowledge to
#define MSG_OWNER 7
// It answers a query from the aircraft it goes to
#define MSG_REPLY 8

#define MSG_PP "PP"
#define MSG_PP_QUERY "PPQ"
#define MSG_BDA "BDA"
#define MSG_BDA_QUERY "BDAQ"
#define MSG_FARM "FARM"
#define MSG_FARM_QUERY "FARMQ"
#define MSG_TGT "TGT"
#define MSG_RFHO "RFHO"
#define MSG_TEXT "TEXT"
// Files of the current mission
#define MSG_AREAS "AREAS"
#define MSG_LINES "LINES"
#define MSG_LASER "LASER"
#define MSG_FILES [MSG_AREAS, MSG_LINES, MSG_LASER]

// What fza_comms_fnc_msgInfo returns for each type
#define INFO_MPD 0
#define INFO_UFD 1
#define INFO_TONE 2
// Stored with the TSD's REC button
#define INFO_REC 3
// Stored from the MSG page, the only way a mission file is
#define INFO_STORE 4

// What fza_comms_fnc_inbox returns for each message
#define INBOX_ID 0
#define INBOX_TYPE 1
#define INBOX_CALLSIGN 2
#define INBOX_TIME 3
#define INBOX_DATA 4
#define INBOX_MAX 48
#define INBOX_PAGE_CELLS 12

// Seconds to wait for an acknowledgement before trying again
#define MSG_ACK_WAIT 3
#define MSG_KEEP_HEARD 60
#define ADVISORY_TIME 15
#define TEXT_LINES 4
#define TEXT_LENGTH 44
#define FARM_REPORTS 7
// Control measures that received present positions are stored in
#define PP_FIRST 93
#define PP_COUNT 7
// How long targets others have sent are shown, seconds
#define TARGETS_TIME 600

// How far data reaches, metres: by radio, for FM1 by its amplifier's setting, and with terrain in the way
#define COMMS_DATA_RANGE [40000, 40000, 30000, 30000]
#define COMMS_DATA_RANGE_FM1 [15000, 30000, 60000, 30000]
#define COMMS_DATA_MASKED [0.05, 0.05, 0.3, 0.3]
// How strong the jamming has to be to stop data, 0 to 1
#define COMMS_DATA_JAM 0.75

// What fza_comms_fnc_farm returns
#define FARM_CALLSIGN 0
#define FARM_TIME 1
#define FARM_POS 2
#define FARM_FUEL 3
#define FARM_GUN 4
#define FARM_RKT 5
#define FARM_RF 6
#define FARM_SAL1 7
#define FARM_SAL2 8
#define FARM_OTHER 9
#define FARM_CHAFF 10
#define FARM_FLARE 11
