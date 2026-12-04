/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponUpdateSelected

Description:
    Keeps the SAFE weapon selected on the turrets local here, so the trigger
    never fires a weapon by itself: every weapon fires through
    fza_fnc_weaponFireExecute. Run every frame on a crew station's machine;
    reselects only after something else changed the selection.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_fnc_weaponUpdateSelected
    ---

Author:
    mattysmith22, Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli"];

{
    if (_heli turretLocal _x && {(_heli currentWeaponTurret _x) != "fza_ma_safe"} && {"fza_ma_safe" in (_heli weaponsTurret _x)}) then {
        _heli selectWeaponTurret ["fza_ma_safe", _x, "fza_ma_safe"];
    };
} forEach [[0], [-1]];
