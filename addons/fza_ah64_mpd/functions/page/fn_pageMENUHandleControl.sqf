#include "\fza_ah64_mpd\headers\mfdConstants.h"
params ["_heli", "_mpdIndex", "_control"];

switch(_control) do {
    case "b1": {
        [_heli, _mpdIndex, "dms"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b2": {
        [_heli, _mpdIndex, "eng"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b3": {
        [_heli, _mpdIndex, "flt"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b4": {
        [_heli, _mpdIndex, "fuel"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b5": {
        [_heli, _mpdIndex, "perf"] call fza_mpd_fnc_setCurrentPage;
    };
    case "b6": {
        [_heli, _mpdIndex, "acutil"] call fza_mpd_fnc_setCurrentPage;
    };    
    case "l3": {
        [_heli, _mpdIndex, "ase"] call fza_mpd_fnc_setCurrentPage;
    };
    case "r6": {
        [_heli, _mpdIndex, "com"] call fza_mpd_fnc_setCurrentPage;
    };
    case "r5": {
        [_heli, _mpdIndex, "com", createHashMapFromArray [["sub", COM_SUB_UTIL]]] call fza_mpd_fnc_setCurrentPage;
    };
    case "t6": {
        [_heli, _mpdIndex, "msg", createHashMapFromArray [["sub", MSG_SUB_SEND]]] call fza_mpd_fnc_setCurrentPage;
    };
    case "t1": {
        [_heli, _mpdIndex, "vid"] call fza_mpd_fnc_setCurrentPage;
    };
    case "l4": {
        [_heli, _mpdIndex, "tsd"] call fza_mpd_fnc_setCurrentPage;
    };
    case "l5": {
        [_heli, _mpdIndex, "wpn"] call fza_mpd_fnc_setCurrentPage;
    };
    case "l6": {
        [_heli, _mpdIndex, "fcr"] call fza_mpd_fnc_setCurrentPage;
    };
};
