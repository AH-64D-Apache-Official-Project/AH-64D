#include "\fza_ah64_dms\headers\constants.h"
/* ----------------------------------------------------------------------------
Function: fza_mplanner_fnc_dtcSeed

Description:
    Sends the planner page its DTC data: the saved DTCs on this map, the idents
    each point file takes, and for "open" the DTC in the aircraft (or what it
    holds), for "readback" what the aircraft holds now. For "comms" it sends the
    communications of every saved DTC, as those are good on any map.

Parameters:
    _mode - "open", "readback", "saves" or "comms"

Returns:
    Nothing

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params [["_mode", "open", [""]]];

private _browser = (uiNamespace getVariable ["fza_mplanner_display", displayNull]) displayCtrl 100;
if (isNull _browser) exitWith {};
private _heli = uiNamespace getVariable ["fza_mplanner_target", objNull];

private _list = {
    params ["_saves"];
    if !(_saves isEqualType []) exitWith {[]};
    (_saves select {_x isEqualType [] && {_x isEqualTypeParams ["", ""]} && {(_x param [2, worldName]) isEqualTo worldName}}) apply {
        createHashMapFromArray [["name", _x # 0], ["json", _x # 1], ["by", _x param [3, ""]]]
    }
};
private _payload = createHashMapFromArray [
    ["mode", _mode],
    ["world", worldName],
    ["loaded", _heli getVariable ["fza_dms_dtcName", ""]],
    ["own", [profileNamespace getVariable ["fza_mplanner_dtc_own", []]] call _list],
    ["mission", [missionNamespace getVariable ["fza_mplanner_dtc_mission", []]] call _list]
];

switch (_mode) do {
    case "open": {
        if (!isNull _heli) then {_payload set ["dtc", fromJSON ([_heli] call fza_dms_fnc_dtcToJson)]};
        // The idents each point file takes, the target file's threats (IconTypeG, the two-letter ones) apart from its
        // targets, and each ident's icon: its textures by name (tsd_icon_data.js) and the colour they are drawn in
        private _idents = createHashMapFromArray [["wp", []], ["hz", []], ["cm", []], ["tt", []], ["th", []]];
        private _icons = createHashMap;
        private _texKey = {
            params ["_path"];
            private _name = toLower ((_path splitString "\/") param [-1, ""]);
            if (_name find ".paa" >= 0) then {_name = _name select [0, _name find ".paa"]};
            if (_name select [(count _name) - 3] == "_ca") then {_name = _name select [0, (count _name) - 3]};
            _name
        };
        {
            private _key = ["wp", "hz", "cm", "", "tt"] param [getNumber (_x >> "type"), ""];
            if (_key == "") then {continue};
            if (_key == "tt") then {
                private _base = _x;
                while {configName _base != "" && {configName _base != "IconTypeG"}} do {_base = inheritsFrom _base};
                if (configName _base == "IconTypeG") then {_key = "th"};
            };
            private _name = configName _x;
            if (_name select [0, 4] == "Icon") then {_name = _name select [4]};
            (_idents get _key) pushBackUnique _name;
            _icons set [_name, [[getText (_x >> "tex")] call _texKey, [getText (_x >> "tex2")] call _texKey, getArray (_x >> "color")]];
        } forEach ("isNumber (_x >> 'type')" configClasses (configFile >> "FzaIconTypes"));
        _payload set ["idents", _idents];
        _payload set ["icons", _icons];
    };
    case "readback": {
        if (!isNull _heli) then {_payload set ["dtc", fromJSON ([_heli, true] call fza_dms_fnc_dtcToJson)]};
    };
    case "comms": {
        private _comms = [];
        {
            _x params ["_scope", "_saves"];
            if !(_saves isEqualType []) then {continue};
            {
                if !(_x isEqualType [] && {_x isEqualTypeParams ["", ""]} && {"""comm""" in (_x # 1)}) then {continue};
                private _data = fromJSON (_x # 1);
                if (isNil "_data" || {!(_data isEqualType createHashMap)}) then {continue};
                private _comm = _data getOrDefault ["comm", 0];
                if !(_comm isEqualType createHashMap) then {continue};
                private _world = _x param [2, worldName];
                _comms pushBack createHashMapFromArray [
                    ["scope", _scope], ["name", _x # 0], ["by", _x param [3, ""]], ["comm", _comm],
                    ["world", getText (configFile >> "CfgWorlds" >> _world >> "description")]
                ];
            } forEach _saves;
        } forEach [
            ["OWN", profileNamespace getVariable ["fza_mplanner_dtc_own", []]],
            ["MISSION", missionNamespace getVariable ["fza_mplanner_dtc_mission", []]]
        ];
        _payload set ["comms", _comms];
    };
};

private _code = format ["window.fzaDtc && window.fzaDtc.receiveSeed(%1);", toJSON _payload];
[_browser, [_code] call fza_mplanner_fnc_jsText] call fza_mpd_fnc_execJs;
