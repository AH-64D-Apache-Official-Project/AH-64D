/* ----------------------------------------------------------------------------
Function: fza_weapons_fnc_edenPylonTurrets

Description:
    In Eden, puts pylons set to the pilot's station back on the gunner's: the
    weapons fire from the gunner's turret, and in multiplayer pylons on the
    pilot's are lost or can't be moved once the crew takes the seats. Run when
    an aircraft's attributes change, a mission loads, before a preview and
    when saving.

Parameters:
    _heli - The aircraft, or objNull for every one in the mission

Returns:
    Nothing

Examples:
    [] call fza_weapons_fnc_edenPylonTurrets

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_heli", objNull, [objNull]]];

if (!is3DEN) exitWith {};
private _helis = (if (isNull _heli) then {all3DENEntities param [0, []]} else {[_heli]}) select {_x isKindOf "fza_ah64base"};
private _moved = 0;
{
    private _pylons = (_x get3DENAttribute "pylons") param [0, ""];
    if (_pylons isEqualType "" && {"[-1]" in _pylons}) then {
        _x set3DENAttribute ["pylons", _pylons regexReplace ["\[-1\]/g", "[0]"]];
        _moved = _moved + 1;
    };
} forEach _helis;
if (_moved > 0) then {[localize "STR_FZA_AH64_PYLONS_EDEN_GUNNER", 0, 6] call BIS_fnc_3DENNotification};
