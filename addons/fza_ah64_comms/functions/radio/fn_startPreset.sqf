/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_startPreset

Description:
    The preset a radio is on until the crew tunes it: GND on VHF and UHF, the battalion on FM1, and the aircraft's own
    company on FM2 (A company's for one outside the three).

Parameters:
    _heli  - The helicopter
    _radio - 0 VHF, 1 UHF, 2 FM1, 3 FM2

Returns:
    Number - 1 to 10

Examples:
    --- Code
    [_heli, 3] call fza_comms_fnc_startPreset
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_radio"];

if (_radio == COMMS_FM2) exitWith {
    1 + (1 max ([([_heli] call fza_comms_fnc_member) # MEMBER_ID] call fza_comms_fnc_company))
};
[PRESET_GROUND, PRESET_BATTALION] select (_radio == COMMS_FM1)
