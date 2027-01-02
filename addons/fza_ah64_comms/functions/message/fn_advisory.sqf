/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_advisory

Description:
    Puts an advisory about the data radios on the crew's UFD and MPDs for a while (fza_fnc_coreGetWCAs).

Parameters:
    _heli - The helicopter
    _mpd - The text on the MPD
    _ufd - The text on the UFD, 11 characters
    _tone - Sounds a tone

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "BDA REPORT", "BDA RPT", true] call fza_comms_fnc_advisory
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_mpd", "_ufd", "_tone"];

if (isNull _heli) exitWith {};
// One machine writes them
if (!local _heli) exitWith {["fza_comms_advisory", _this, _heli] call CBA_fnc_targetEvent};
if (crew _heli findIf {isPlayer _x} == -1) exitWith {};

private _list = (_heli getVariable ["fza_comms_advisories", []]) select {(_x # 2) > CBA_missionTime && {(_x # 1) != _ufd}};
_heli setVariable ["fza_comms_advisories", [[_mpd, _ufd, CBA_missionTime + ADVISORY_TIME, _tone]] + _list, true];
