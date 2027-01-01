/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_msgToStore

Description:
    The newest received message that the TSD's REC button stores.

Parameters:
    _heli - The helicopter

Returns:
    String - its ID, "" when there is none

Examples:
    --- Code
    [_heli] call fza_comms_fnc_msgToStore
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_comms\headers\comms.h"
params ["_heli"];

private _ids = +(_heli getVariable ["fza_comms_inbox", []]);
reverse _ids;
private _at = _ids findIf {
    private _message = _heli getVariable ["fza_comms_msg_" + _x, []];
    _message isNotEqualTo [] && {([_message # 0] call fza_comms_fnc_msgInfo) # INFO_REC}
};
if (_at == -1) then {""} else {_ids # _at}
