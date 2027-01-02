/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_commSeed

Description:
    Sends the planner page's Communications tab what is in the mission at this
    moment, when that has changed: the other friendly aircraft, the aircraft's
    own call sign, and what its presets hold where the DTC leaves them blank.

Parameters:
    None

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
private _browser = (uiNamespace getVariable ["fza_mplanner_display", displayNull]) displayCtrl 100;
if (isNull _browser) exitWith {};
private _heli = uiNamespace getVariable ["fza_mplanner_target", objNull];

// As the player sees it, who can be standing beside an empty aircraft
private _aircraft = ([player, true] call fza_comms_fnc_directory) select {(_x # 0) != _heli};
private _defaults = [];
for "_i" from 1 to 10 do {_defaults pushBack ([player, _i] call fza_comms_fnc_presetDefault)};
private _suffixes = [];
for "_i" from 1 to 99 do {_suffixes pushBack ([objNull, _i] call fza_comms_fnc_suffix)};
private _json = toJSON createHashMapFromArray [
    ["own", [_heli] call fza_comms_fnc_member],
    ["aircraft", _aircraft apply {_x select [1, 3]}],
    ["defaults", _defaults],
    ["suffixes", _suffixes]
];
if (_json isEqualTo (uiNamespace getVariable ["fza_mplanner_commSent", ""])) exitWith {};
uiNamespace setVariable ["fza_mplanner_commSent", _json];

private _code = format ["window.fzaComm && window.fzaComm.receiveLive(%1);", _json];
[_browser, [_code] call fza_mplanner_fnc_jsText] call fza_mpd_fnc_execJs;
