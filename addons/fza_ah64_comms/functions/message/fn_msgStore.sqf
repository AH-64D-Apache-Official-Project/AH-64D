/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgStore

Description:
    Stores a received message and takes it off the list. One that can no longer be used, such as a target that has
    since been destroyed, is taken off as well.

Parameters:
    _heli - The helicopter
    _id - The message's ID

Returns:
    Boolean - false when nothing was stored

Examples:
    --- Code
    [_heli, "4_12"] call fza_comms_fnc_msgStore
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli", "_id"];

private _list = [_heli] call fza_comms_fnc_inbox;
private _message = _list param [_list findIf {(_x # INBOX_ID) == _id}, []];
if (_message isEqualTo []) exitWith {false};
_message params ["", "_type", "_callSign", "", "_data"];
private _stored = [_heli, _type, _callSign, _data] call fza_comms_fnc_msgApply;
if (_stored || {([_type] call fza_comms_fnc_msgInfo) # INFO_REC}) then {[_heli, _id] call fza_comms_fnc_msgDelete};
_stored
