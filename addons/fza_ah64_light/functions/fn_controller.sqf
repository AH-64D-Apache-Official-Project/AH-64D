/* ----------------------------------------------------------------------------
Function: fza_light_fnc_controller

Description:
    Sets the helicopter's lights from the lighting panels' knobs and levers and
    the electrical power. Runs on the crew's machines; the outputs are
    animation sources, which light the lamps on every machine.

Parameters:
    _heli - The helicopter

Returns:
    Nothing

Examples:
    --- Code
    [_heli] call fza_light_fnc_controller
    ---

Author:
    Snow(dryden)
---------------------------------------------------------------------------- */
#include "\fza_ah64_light\headers\lightConstants.h"
params["_heli"];

private _battBusOn = _heli getVariable "bmkhs_battBusOn";
private _powerOn   = (_heli getVariable "bmkhs_acBusOn") && (_heli getVariable "bmkhs_dcBusOn");

//force pilot light
if (!isLightOn _heli && CBA_missionTime > 0) then {
    _heli setPilotLight true;
};

// Sent only when it changes
private _set = {
    params ["_source", "_value"];
    if (abs ((_heli animationSourcePhase _source) - _value) > 0.01) then {
        _heli animateSource [_source, _value];
    };
};
// A knob's step up from OFF, as the lamps are lit
private _level = {
    params ["_knob", "_levels"];
    (ceil ((_heli animationPhase _knob) * _levels - 0.05)) / _levels
};

private _pltFlood = 0;
private _cpgFlood = 0;
if (_battBusOn) then {
    _pltFlood = ["plt_flood_knob", LIGHT_FLOOD_LEVELS] call _level;
    _cpgFlood = ["cpg_flood_knob", LIGHT_FLOOD_LEVELS] call _level;
};
["plt_flood", _pltFlood] call _set;
["cpg_flood", _cpgFlood] call _set;
["landing_light", [0, 1] select (_battBusOn && {_heli getVariable "fza_ah64_lightSearchLight"})] call _set;

private _form    = 0;
private _lampsOn = false;
if (_powerOn) then {
    _form    = ["plt_extlt_form", LIGHT_FORM_LEVELS] call _level;
    _lampsOn = ["plt_extlt_nav", "plt_anticollision"] findIf {round (2 * (_heli animationPhase _x)) != 1} >= 0;
};
["light_form", _form] call _set;
// fza_light_fnc_lamps shows the position lights and strobes while the collision light is on
if (isCollisionLightOn _heli isNotEqualTo _lampsOn) then {
    _heli setCollisionLight _lampsOn;
};

ace_map_vehicleLightCondition = ([_cpgFlood, _pltFlood] select ((_heli call fza_fnc_currentTurret) isEqualTo [-1])) > 0;
