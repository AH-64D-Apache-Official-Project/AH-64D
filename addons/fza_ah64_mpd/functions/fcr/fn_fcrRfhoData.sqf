/* ----------------------------------------------------------------------------
Function: fza_mpd_fnc_fcrRfhoData

Description:
    What RF HO hands over: the NTS, as the last scan had it.

Parameters:
    _heli - The helicopter

Returns:
    Array of [target, position ASL, type, moving, when it was scanned], empty without an NTS

Examples:
    --- Code
    [_heli] call fza_mpd_fnc_fcrRfhoData
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

(_heli getVariable ["fza_ah64_fcrNts", []]) params [["_target", objNull], ["_pos", [0, 0, 0]], ["_record", []], ["_scanned", -1]];
if (!alive _target) exitWith {[]};
// One that was handed over to this aircraft has its own time
if (_scanned < 0) then {_scanned = (_heli getVariable ["fza_ah64_fcrLastScan", []]) param [2, 0]};
[_target, _pos, _record param [1, 0], _record param [2, false], _scanned]
