/* ----------------------------------------------------------------------------
Function: fza_hydra_fnc_dudsToZeus
Description: Server side. Lets Zeus edit duds, each by a logic it is attached
    to. Deleting either deletes the other.
Parameters: _duds     - the duds
            _curators - Zeus modules
Returns: Nothing
Author: Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_duds", "_curators"];

_duds = _duds select {!isNull _x};
if (_duds isEqualTo [] || {_curators isEqualTo []}) exitWith {};

private _handles = _duds apply {
    private _dud    = _x;
    private _handle = attachedTo _dud;
    if (isNull _handle) then {
        if (isNull fza_hydra_dudGroup) then {fza_hydra_dudGroup = createGroup sideLogic};
        _handle = fza_hydra_dudGroup createUnit ["fza_ah64_dud", [0, 0, 0], [], 0, "CAN_COLLIDE"];
        _handle setPosASL getPosASL _dud;
        _handle setDir getDir _dud;
        _dud attachTo [_handle];
        _handle setVariable ["fza_hydra_dud", _dud];
        _dud setVariable ["fza_hydra_handle", _handle];
        _handle addEventHandler ["Deleted", {deleteVehicle ((_this # 0) getVariable ["fza_hydra_dud", objNull])}];
        _dud addEventHandler ["Deleted", {deleteVehicle ((_this # 0) getVariable ["fza_hydra_handle", objNull])}];
    };
    _handle
};

{_x addCuratorEditableObjects [_handles, false]} forEach _curators;
