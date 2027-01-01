/* ----------------------------------------------------------------------------
Function: fza_comms_fnc_acreReady

Description:
    Whether ACRE can be used for one thing on this machine. Each thing lists the ACRE functions it needs, so a
    version of ACRE without them leaves that one thing out instead of causing script errors. What is missing is
    logged once.

Parameters:
    _need - "racks", "tune", "use", "talk", "volume", "intercom" or "presets"

Returns:
    Boolean

Examples:
    --- Code
    ["tune"] call fza_comms_fnc_acreReady
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_need"];

private _ready = missionNamespace getVariable "fza_comms_acreNeeds";
if (isNil "_ready") then {
    private _data  = ["acre_sys_data_fnc_dataEvent", "acre_sys_data_fnc_isRadioInitialized"];
    private _racks = ["acre_api_fnc_areVehicleRacksInitialized", "acre_api_fnc_getVehicleRacks", "acre_sys_rack_fnc_getMountedRadio"] + _data;
    private _needs = [
        ["racks",    _racks],
        ["tune",     _racks + ["acre_main_fnc_fastHashCreate"]],
        ["use",      _racks + ["acre_sys_rack_fnc_startUsingMountedRadio", "acre_sys_rack_fnc_stopUsingMountedRadio", "acre_api_fnc_setCurrentRadio", "acre_api_fnc_getCurrentRadio"]],
        ["talk",     _racks + ["acre_sys_core_fnc_handleMultiPttKeyPress", "acre_sys_core_fnc_handleMultiPttKeyPressUp", "acre_api_fnc_setCurrentRadio", "acre_api_fnc_getCurrentRadio"]],
        ["volume",   _racks + ["acre_sys_data_fnc_processRadioEvent"]],
        ["intercom", ["acre_sys_intercom_fnc_getStationConfiguration", "acre_sys_intercom_fnc_setStationConfiguration", "acre_sys_intercom_fnc_handlePttKeyPress", "acre_sys_intercom_fnc_handlePttKeyPressUp"]],
        ["presets",  ["acre_api_fnc_getPreset", "acre_api_fnc_getPresetChannelData"]]
    ];
    private _loaded = isClass (configFile >> "CfgPatches" >> "acre_main");
    // Only settled once the mission runs, as what ACRE lacks before then may still come
    private _settled = !_loaded || {time > 0};
    _ready = createHashMapFromArray (_needs apply {
        _x params ["_name", "_functions"];
        private _missing = _functions select {!((missionNamespace getVariable [_x, 0]) isEqualType {})};
        if (_settled && _loaded && {_missing isNotEqualTo []}) then {
            diag_log text format ["[AH-64D] COMMS: ACRE %1 can't be used for '%2', missing %3", getText (configFile >> "CfgPatches" >> "acre_main" >> "versionStr"), _name, _missing joinString ", "];
        };
        [_name, _loaded && {_missing isEqualTo []}]
    });
    if (_settled) then {fza_comms_acreNeeds = _ready};
};

_ready getOrDefault [_need, false]
