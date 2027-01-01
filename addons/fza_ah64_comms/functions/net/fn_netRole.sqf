/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_netRole

Description:
    What a net's settings say about one of its members.

Parameters:
    _roles    - The net's settings, fza_comms_netRoles_<n>
    _member   - The helicopter, objNull for a planned member that is not in the mission
    _callSign - Its call sign

Returns:
    Array - [team member, primary: PRI_AUTO, PRI_OFF or PRI_ON]

Examples:
    --- Code
    [_roles, _member, "GUN12"] call fza_comms_fnc_netRole
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_roles", "_member", "_callSign"];

private _at = [_roles, _member, _callSign] call fza_comms_fnc_memberFind;
if (_at == -1) exitWith {[true, PRI_AUTO]};
private _primary = (_roles # _at) param [3, PRI_AUTO];
[
    ((_roles # _at) param [2, true]) isNotEqualTo false,
    [PRI_AUTO, _primary] select (_primary in [PRI_OFF, PRI_ON])
]
