/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_subscriberIds

Description:
    Every datalink subscriber ID an aircraft can have: 0-39, A-Z and 1A-3I, in that order.

Parameters:
    None

Returns:
    Array of strings

Examples:
    --- Code
    call fza_comms_fnc_subscriberIds
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
if (isNil "fza_comms_ids") then {
    private _letters = toArray "ABCDEFGHIJKLMNOPQRSTUVWXYZ" apply {toString [_x]};
    private _ids = [];
    for "_i" from 0 to 39 do {_ids pushBack str _i};
    _ids append _letters;
    {
        private _tens = _x;
        _ids append (_letters apply {_tens + _x});
    } forEach ["1", "2", "3"];
    fza_comms_ids = _ids select [0, (_ids find "3I") + 1];
};
fza_comms_ids
