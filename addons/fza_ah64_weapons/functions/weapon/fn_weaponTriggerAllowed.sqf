/* ----------------------------------------------------------------------------
Function: fza_fnc_weaponTriggerAllowed

Description:
    Whether this machine's trigger may fire the crew station's weapon: the
    player alive and conscious, looking from this aircraft, with no map, menu,
    dialog, chat, Zeus or pause in the way. A press is also refused when it is
    a click of Hatchet's cockpit cursor or of the radial menu; a held trigger
    is not stopped by the cursor passing over a switch.

Parameters:
    _heli  - The helicopter
    _press - (optional, default true) A new press, rather than a trigger held

Returns:
    True when the trigger may fire

Examples:
    --- Code
    [_heli, true] call fza_fnc_weaponTriggerAllowed
    ---

Author:
    Snow(Dryden)
---------------------------------------------------------------------------- */
params ["_heli", ["_press", true]];

alive player
    && {lifeState player in ["HEALTHY", "INJURED"]}
    && {!(player getVariable ["ACE_isUnconscious", false])}
    && {cameraOn == _heli}
    && {!visibleMap}
    && {!dialog}
    && {isNull findDisplay 49}
    && {isNull findDisplay 24}
    && {isNull curatorCamera}
    && {!isGamePaused}
    && {!(uiNamespace getVariable ["fza_radialOpen", false])}
    && {!_press || {isNil "hct_interaction_currentButton" && {!(uiNamespace getVariable ["hct_interaction_mouseBlocker", false])}}}
