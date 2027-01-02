/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netRole

Description:
    What a net's settings say about one of its members.

Parameters:
    _roles    - The net's settings, fza_comms_netRoles_<n>
    _member   - The helicopter, objNull for a planned member that is not in the mission
    _callSign - Its call sign
    _id       - Its subscriber ID

Returns:
    Array - [team member, primary: PRI_AUTO, PRI_OFF or PRI_ON]

Examples:
    --- Code
    [_roles, _member, "GUN12", "1B"] call fza_comms_fnc_netRole
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_roles", "_member", "_callSign", "_id"];

private _at = [_roles, _member, _callSign, _id] call fza_comms_fnc_memberFind;
if (_at == -1) exitWith {[true, PRI_AUTO]};
private _primary = (_roles # _at) param [4, PRI_AUTO];
[
    ((_roles # _at) param [3, true]) isNotEqualTo false,
    [PRI_AUTO, _primary] select (_primary in [PRI_OFF, PRI_ON])
]
