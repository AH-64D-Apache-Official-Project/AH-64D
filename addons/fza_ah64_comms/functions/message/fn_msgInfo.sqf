/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgInfo

Description:
    What each type of message is called, and whether it sounds a tone.

Parameters:
    _type - The type, from comms.h

Returns:
    Array - [name on the MPD, name on the UFD, tone, stored with the TSD's REC button, stored from the MSG page]

Examples:
    --- Code
    ["PP"] call fza_comms_fnc_msgInfo
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_type"];

if (isNil "fza_comms_msgInfo") then {
    fza_comms_msgInfo = createHashMapFromArray [
        ["PP",    ["PP REPORT",      "PP RPT",      false, true,  true]],
        ["PPQ",   ["PP QUERY",       "PP QUERY",    false, false, false]],
        ["BDA",   ["BDA REPORT",     "BDA RPT",     true,  true,  true]],
        ["BDAQ",  ["BDA QUERY",      "BDA QUERY",   false, false, false]],
        ["FARM",  ["FARM REPORT",    "FARM RPT",    false, true,  true]],
        ["FARMQ", ["FARM QUERY",     "FARM QUERY",  false, false, false]],
        ["TGT",   ["FCR TGT REPORT", "FCR TGT RPT", true,  true,  true]],
        ["RFHO",  ["RFHO",           "RFHO",        true,  true,  true]],
        ["TEXT",  ["FREE TEXT",      "FREE TEXT",   true,  false, false]],
        ["AREAS", ["AREAS FILE",     "AREAS FILE",  true,  false, true]],
        ["LINES", ["LINES FILE",     "LINES FILE",  true,  false, true]],
        ["LASER", ["LASER CODES",    "LASER CODES", true,  false, true]]
    ];
};
fza_comms_msgInfo getOrDefault [_type, [_type, _type, false, false, false]]
