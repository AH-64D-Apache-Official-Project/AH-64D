/* ----------------------------------------------------------------------------
Function: fza_light_fnc_handleControl

Description:
    Handles the lighting key binds. The panels' own knobs and levers are turned
    by the interaction itself.

Parameters:
    _heli - The helicopter to act on
    _system - the name of the system that the touched control belongs to
    _control - the name of the control that has been touched

Returns:
    Nothing

Examples:
    --- Code
    [_heli, "light", "FLOODLIGHTING"] call fza_light_fnc_handleControl
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", "_system", "_control"];

switch (_control) do {
    case "FLOODLIGHTING": {
        private _knob = ["cpg_flood_knob", "plt_flood_knob"] select ((_heli call fza_fnc_currentTurret) isEqualTo [-1]);
        _heli animateSource [_knob, [1, 0] select (_heli animationPhase _knob > 0.01), true];
        playSound "fza_ah64_button_rotary";
    };
    // OFF, or RED
    case "collisionToggle": {
        _heli animateSource ["plt_anticollision", [0.5, 0] select (round (2 * (_heli animationPhase "plt_anticollision")) == 1), true];
        playSound "fza_ah64_switch_flip3";
    };
};
