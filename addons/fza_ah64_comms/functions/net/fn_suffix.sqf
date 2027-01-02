/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_suffix

Description:
    One of the names on the SUFFIX page: the DTC's, or the usual one. The entries that have neither are open.

Parameters:
    _heli   - The helicopter, objNull for the usual ones
    _number - 1 to 99

Returns:
    String, "" when open

Examples:
    --- Code
    [_heli, 1] call fza_comms_fnc_suffix
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_number"];

private _set = if (isNull _heli) then {""} else {(_heli getVariable ["fza_comms_suffixes", []]) param [_number - 1, ""]};
if (_set != "") exitWith {_set};
if (isNil "fza_comms_suffixNames") then {
    fza_comms_suffixNames = [
        "COMMANDER", "COFS/XO", "", "ADC S", "G1/S1", "ADC M", "G3/S3", "G3/S3 AIR", "G4/S4 SUP SGT", "G5/S5", "ACFT/FO/LNO 1",
        "ACFT/FO/LNO 2", "ACFT/FO/LNO 3", "ACFT/FO/LNO 4", "ACFT 5", "ACFT 6", "ACFT 7", "ACFT 8", "ACFT 9", "ACFT 10",
        "ACFT MAINT OFF", "AIR DEF OFF", "ALO/TACTP", "AME"
    ];
    // Aircraft again from the 61st, where there are more than ten
    for "_i" from 61 to 72 do {fza_comms_suffixNames set [_i - 1, format ["ACFT %1", _i - 49]]};
    fza_comms_suffixNames = fza_comms_suffixNames apply {if (isNil "_x") then {""} else {_x}};
};
fza_comms_suffixNames param [_number - 1, ""]
