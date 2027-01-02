/* ----------------------------------------------------------------------------
Function: fza_ase_fnc_rJamAcreSignal

Description:
    ACRE's signal for a received transmission, from the custom signal function that was
    there before ours (another mod's) or else ACRE's own, weakened by this player's radar
    jammer comms jamming (fza_ase_fnc_rJamComms).

Parameters:
    ACRE's custom signal function parameters: frequency, power, receiving and sending radio

Returns:
    Array - [signal 0-1, signal dBm]

Examples:
    [fza_ase_commsAcreWrapper] call acre_api_fnc_setCustomSignalFunc

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#define NO_SIGNAL [0, -992]
private _args = _this;
private _core = nil;
// A mod that wraps ours in turn calls back into it; that call goes straight to ACRE's own
if (!isNil "fza_ase_commsAcreBase" && {isNil "fza_ase_commsAcreInside"}) then {
    fza_ase_commsAcreInside = true;
    // A script error in the other mod's function stays in here
    isNil {_core = ([0] apply {_args call fza_ase_commsAcreBase}) param [0]};
    fza_ase_commsAcreInside = nil;
};
if (isNil "_core" || {!(_core isEqualType [])}) then {
    _core = ["acre_sys_signal_fnc_getSignalCore", _args, NO_SIGNAL] call fza_comms_fnc_acreCall;
};

private _jam = missionNamespace getVariable ["fza_ase_commsAcreJam", 0];
if (_jam <= 0) exitWith {_core};

if !(_core isEqualTypeParams [0, 0]) then {_core = NO_SIGNAL};
_core params ["_px", "_maxSignal"];
[(_px - _jam / 110) max 0, _maxSignal - _jam]
